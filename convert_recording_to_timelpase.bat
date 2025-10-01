@echo off

:: convert to normalized timestep bc ffmpeg doens't like long videos w/ this setup
ffmpeg -i input.mkv -vf "fps=1/6" -an -c:v libx264 -preset ultrafast -crf 18 temp_normalized.mp4

:: create timelapse frome normalized timestep video
set SPEEDUP_FACTOR=360
set /a PTS_DIVISOR=%SPEEDUP_FACTOR%
ffmpeg -i temp_normalized.mp4 -vf "setpts=PTS/%PTS_DIVISOR%,fps=60" -c:v libx264 -preset slow -crf 10 timelapse_raw.mp4

:: Hold on last frame for 2 seconds and set last frame as first frame
ffmpeg -sseof -3 -i timelapse_raw.mp4 -vsync 0 -q:v 2 -update true last.png
ffmpeg -i timelapse_raw.mp4 -vf "tpad=stop_mode=clone:stop_duration=2" -c:v libx264 -preset slow -crf 10 temp_with_hold.mp4
ffmpeg -i last.png -i temp_with_hold.mp4 -filter_complex "[0:v][1:v]concat=n=2:v=1[outv]" -map "[outv]" -c:v libx264 -preset slow -crf 10 temp_video_with_thumbnail.mp4
ffmpeg -i temp_video_with_thumbnail.mp4 -c:v libx264 -profile:v high -level 4.0 -pix_fmt yuv420p -movflags +faststart -preset slow -crf 18 timelapse.mp4

:: Cleanup intermediate files
del temp_normalized.mp4
del timelapse_raw.mp4
del temp_with_hold.mp4
del temp_video_with_thumbnail.mp4 
del last.png

:: Run adding audio script if it exists
if exist add_audio.bat (
    call add_audio.bat
)
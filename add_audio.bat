@echo off
:: Need this to read varibles in if statements
setlocal enabledelayedexpansion

:: Depending on the input type, conver to wav
if exist input.flac (
	ffmpeg -i input.flac -c:v copy  -b:a 320k  input.wav
	
	set "condition=true"
)

if exist input.mp3 (
	ffmpeg -i input.mp3 -c:v copy  -b:a 320k  input.wav
	
	set "condition=true"
)

if exist input.ogg (
	ffmpeg -i input.ogg -c:v copy  -b:a 320k  input.wav
	
	set "condition=true"
)


:: Check if input exists
if exist input.wav (
	:: Ask user how much to trim audio and for volume
	echo "There's 0 error checking here so don't fuck up the input :)"
	set /P trim="Trim Audio?: ":
	set /P volume="Volume (1.0 is 100): ":

	:: Trim audio, adjust volume, and overwrite audio track
	ffmpeg -i input.wav -ss !trim! -vcodec copy -acodec copy audio-trimed.wav
	ffmpeg -i audio-trimed.wav -filter:a volume=!volume! audio_volume.wav
	ffmpeg -i timelapse.mp4 -i audio_volume.wav -c:v copy -map 0:v:0 -map 1:a:0 -shortest timelapse_audio.mp4
	
	:: Cleanup temp files
	del timelapse.mp4
	del audio-trimed.wav
	del audio_volume.wav
	
	:: Remove temp wav file if it was created
	if "!condition!" == "true" (
		del input.wav
	)
	
	:: Rename temp timelapse to final name
	ren timelapse_audio.mp4 timelapse.mp4
	
) else (
    echo No Audio Found
	pause
)
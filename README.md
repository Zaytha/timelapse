# Timelapse

# Prerequisites
### OBS
Setup OBS using to record at 1 frame every 6 seconds. <br>
I'm following [this guide](https://obsproject.com/forum/threads/obs-timelapse-recording.126959/), the instructions
for which are written out below.

### FFMPEG
You'll need to install [ffmpeg](https://ffmpeg.org/) and setup the PATH variable for windows <br>


# Using
Rename the OBS's exported video file to `input.mkv` and place it next to the `convert_recording_to_timelapse.bat`. <br>
If you want to add audio, rename your desired song to `input` and add it to the same location. <br>
`.mp3  .wav .ogg .flac` are acceptable formats. (i.e: `input.mp3`)

Running the `convert_recording_to_timelapse.bat` will convert the video to timelapse, and run the `add_audio.bat` 
automatically.

The `add_audio.bat` will ask you how long you'd like to trim your audio in seconds. <br>
(i.e. inputting `98` will trim 1 minute and 38 seconds of the beginning of the input audio file) <br>

Next you'll be asked to input a value for volume as a factor of 1. <br>
(1.0 will be at 100% of original volume, 0.25 will be at 25%, etc.) <br>

If you want adjust the audio, you can re-run the `add_audio.bat` file and add new settings. <br>

The final outputted video will be `timelapse.mp4`.

# Blender Setup
In blender, you can select `Window > New Main Window` to create a new window that OBS can record. <br>
If you use my `startup.blend` file, you can open the Timelapse workspace, then open a new main window to 
get the 3 perspective view for timelapses.

# OBS Setup
## Output -> Recording
![obs1.png](images/obs1.png)
### Recording Settings
**Recording Format**: Set path to this folder <br>
**Video Encoder**: x264 <br>

### Encoder Settings
**Rate Control**: CRF <br>
**CRF**: 10 <br>
**Keyframe Interval**: 0s <br>
**CPU Usage Preset**: Slow <br>
**Profile**: high <br>

## Video
![obs2.png](images/obs2.png)
Set to **Common FPS Values** <br>
**Numerator**: 1 <br>
**Denominator**: 6 <br>
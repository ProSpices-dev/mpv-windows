# mpv-windows

Portable MPV media player setup for Windows with custom config, keybindings, and tools.

## Includes
- `mpv/mpv.conf` — video, audio, subtitle settings (gpu-hq, hardware decoding)
- `mpv/input.conf` — custom keybindings (zoom, console)
- `enhance-frames.bat` — extract & upscale video frames with Real-ESRGAN
- `yt-dlp.exe` — stream YouTube and other sites directly in MPV
- `ffmpeg.exe` — video processing

## Quick Start

### 1. Register MPV (run as Administrator)
```bat
mpv-register.bat
```

### 2. Config location
```
mpv\mpv.conf
mpv\input.conf
```

### 3. Stream a URL
```bat
mpv.exe "https://youtube.com/watch?v=..."
```

### 4. Keybindings
| Key | Action |
|-----|--------|
| `Ctrl + Scroll Up` | Zoom in |
| `Ctrl + Scroll Down` | Zoom out |
| `Ctrl + 0` | Reset zoom |
| `F1` | Open console |

### 5. Enhance frames with Real-ESRGAN
```bat
enhance-frames.bat
```

## Requirements
- Windows 10/11 x64
- GPU with Vulkan support (for Real-ESRGAN)

## Update
```bat
updater.bat
```

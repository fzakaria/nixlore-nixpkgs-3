From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 23.1.0 -> 23.2.1
Date: Tue, 18 Jun 2019 13:15:42 +0000
Message-ID: <63315.r251087483@nixpkgs.nixlore.dev>
In-Reply-To: <63315@nixpkgs.nixlore.dev>
References: <63315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63315#pullrequestreview-251087483
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested ACK.

changes:

```
git log --format=%s --no-merges 23.1.0..23.2.1   | sort
```

```
CI: Build caption output support on OSX by default
CI: Build CEF with OS X 10.11 target
CI: Fix travis test on OSX
CI: Use swig 3.0.12 on OSX
CI: Use swig 3.04 on OSX
cmake: Generate obs.rc out-of-tree
CONTRIBUTING.rst: Improve commit guidelines
Decklink: inital preview out work
decklink-output-ui: Fix memory leak
decklink, win-dshow: Use obs_source_output_video2
deps/media-playback: YUV444P support
deps/obs-scripting: Expose obs_output_output_caption_text1 to scripts
GitHub: Add funding buttons
image-source: Set default size of color source to canvas size
Improve locales
libobs: Add ability to set spinbox property suffix
libobs: Add additional effect debugging information
libobs: Add better default source color range handling
libobs: Add function to remove properties
libobs: Add minimum display duration to caption data
libobs: Add property groups
libobs: Add support for F25-F35 hotkeys on Linux
libobs: Add transition and showing counter functions
libobs: Allow Win32 pipes to pass STDERR for logging of errors
libobs: Clear all compiler warnings
libobs-d3d11: Bad indices in log output
libobs: Disable blending when converting sources
libobs: Fix crashes from wrong types
libobs: Fix GS_UNSIGNED_LONG definition
libobs: Fix lockup when an encode call fails
libobs: Fix move assignment operator for ComPtr
libobs: Fix null pointer dereference
libobs: Fix shader for GLSL
libobs: Fix various alpha issues
libobs/graphics: Support debug markers
libobs: Initialize service before starting output
libobs: libobs-d3d11: obs-filters: No excess alpha
libobs-opengl: Clear some conversion and uncaught switch cases warnings
libobs: Pair encoders only when output actually starts
libobs: Remove saturate from RGB -> YUV conversion
libobs: Remove unreachable YUV decode paths
libobs: Restore casts to fix Clang warnings
libobs: Simplify YUV conversion
libobs: Support limited color range for RGB/Y800 sources
libobs: UI: Fix rotated line scale
libobs: UI: Remove Qt usage from graphics thread
libobs: UI: Use graphics debug markers
libobs: Update version to 23.2.0
libobs: Update version to 23.2.1
libobs: Use RTLD_FIRST when loading libraries on macOS
libobs/util: Add function to get executable path
linux-capture: Add randr support
obs-browser: Close browser panels early
obs-ffmpeg: Add logging of last error for passing to UI
obs-ffmpeg: Bind network buffer size in the UI
obs-ffmpeg: Fix jim-nvenc initial DTS for fractional FPS
obs-ffmpeg: Fix VAAPI CBR
obs-ffmpeg: Move ffmpeg-mux to executable dir
obs-filters: Add luma key filter
obs-filters: Fix opacity on image mask/blend filter
obs-filters: Remove unused key_rgb shader variable
obs-filters: Remove unused variable for color key
obs-filters: Use int sliders for opacity
obs-frontend-api: Access system tray icon from API
obs-frontend-api: Add func to add custom docks
obs-frontend-api: Add func to trigger a Studio Mode transition
obs-frontend-api: Add methods to get/set transition duration
obs-outputs: Fix leak with certs for rtmp
obs-outputs: Fix undefined MSG_NOSIGNAL
obs-outputs: Return error instead emitting SIGPIPE
obs-qsv: Update libmfx, fix QSV with new DCH drivers
plugins: Clear all compiler warnings
README.rst: Add contributing/donating link
Remove double spaces from localization
Revert "libobs: libobs-d3d11: obs-filters: No excess alpha"
rtmp-services: Add OnlyFans streaming service
rtmp-services: Update GameTips.tv
rtmp-services: Update Mixer keyframe interval
UI: Add ability to center items vertically/horizontally
UI: Add ability to copy/paste scene filters
UI: Add ability to set properties spinbox suffix
UI: Add ability to use rich text in warning dialogs
UI: Add default color for the preview background
UI: Add hotkey to toggle preview
UI: Add hover color to hotkey icons
UI: Add Linux AppStream metadata
UI: Add null check for rename of default theme
UI: Add Patreon contributors to About dialog
UI: Add support for property groups
UI: Add text autoselect for source rename
UI: Add text autoselect on scene rename
UI: Add Transition Previews
UI: Add two-factor authentication warning for Twitch
UI: Add warning / critical QMessageBox wrappers
UI: Block SIGPIPE in all threads
UI: Change fader type to log
UI: Change icons to svg
UI: Change volume to dB in adv audio properties
UI: Check for valid systen tray pointer
UI: Correct custom property implementation
UI: Dark theme consistency for Scenes vs Sources
UI: Do not allow mouse wheel for volume slider
UI: Do not remove focus on mouse leave events
UI: Don't hide cursor over multiview
UI: Don't update stats dock if hidden
UI: Ensure frontend event is removed on object deletion
UI: Estimate recording time left until disk is full
UI: Fix bandwidth test flag being saved to stream key
UI: Fix bug with custom source list item color
UI: fix crash due to NULL dereference
UI: Fix editor inheriting source list stylesheet
UI: Fix group checkbox icons not working in Dark theme
UI: Fix incorrect padding usage in Rachni theme
UI: Fix issue where rec time left would show negative time
UI: Fix Linux build without PulseAudio
UI: Fix output icon size. Add padding to settings list items
UI: Fix preview/program label alignment
UI: Fix Q_PROPERTY compiling warnings
UI: Fix remux dialog ignoring filename changes
UI: Fix size of output icon
UI: Fix system tray not working
UI: Fix theme bug when updating from older versions
UI: Fix theme issues with hotkey icons
UI: Fix theme issues with vis/lock checkboxes
UI: Fix theme showing incorrect theme when on Dark
UI: Fix "Toggle Preview" hotkeys duplicating
UI: Fix transition A/B labels on macOS/Linux
UI: Fix tray icon showing up on startup even if off
UI: Fix unable to escape when renaming scene
UI: Fix unencoded stream failure
UI: Fix whitespace issues with "ignore wheel" widgets
UI: Hide Alpha channel field from the color picker
UI: Hide border for General Settings container
UI: Hide border for Output Settings container
UI: Ignore wheelEvent for properties
UI: Improve look of Dark theme
UI: Increment bitrates by 50
UI, libobs, text-freetype2: Add missing pragma once in header files
UI: Log group items on startup
UI: Make two-auth message a bit friendlier
UI: Make volume faders more precise
UI: Only execute "What's New" code on win32
UI: Refactor Audio Settings tab structure
UI: Remove 5 file limit for drag & drop
UI: Remove icons from settings button box
UI: Remove mac browser workarounds, improve stability
UI: Remove settings horizontal lines
UI: Remove SourceListWidget
UI: Remove unused helper function renderVB
UI: Remove unused hotkey qss items
UI: Rename Default theme to System
UI: Rename UI files for consistency
UI: Revert Dark theme Scenes font change
UI: Separate delegate class into header file
UI: Show a message in the empty source list
UI: Show correct version in about dialog
UI: Show output's last error in failure dialog
UI: Simplify locked/visibility checkboxes
UI: Truncate text in hotkeys interface
UI: Update error message severity levels and show additional info
UI/updater: Add manifest file for DPI awareness
UI/updater: Add marquee progress bar for existing file check
UI/updater: Update some text for clarity
UI: Use better link for Twitch two-factor warning
UI: Use escaped html for about dialog
UI: Use icons for hotkey buttons
UI: Use theme colors setting for Projectors too
Update translations from Crowdin
Use proper capitalization for string
vlc-video: Enable audio track selection
vlc-video: Enable subtitle track selection
win-capture: Add discord to game capture blacklist
win-capture/graphics-hook: Check if mutex abandoned
win-dshow: fix issue decoding some H.264 stream
win-wasapi: Call CoInitializeEx in reconnect thread
win-wasapi: Fix audio capture after unplugging device
win-wasapi: Speaker enum fixes
win-wasapi: Unapply/reapply audio monitoring on reconnect
```

Reviewed-by: jb55 <jb55@users.noreply.github.com>

From: "TerkiKerel" <TerkiKerel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MPV or GnomeMPV not play video files
Date: Sun, 03 Dec 2017 13:18:51 +0000
Message-ID: <32272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32272
X-GitHub-Login: TerkiKerel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I am using Ubuntu 16.04 with latest nix stable version.

I install mpv. When I play a audio file it plays from command line. But when I start a video file it gives this error:

libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
[vo/opengl/x11] X11 error: BadValue (integer parameter out of range for operation)
[vo/opengl/x11] Type: 0, display: 0x7f34e022e9f0, resourceid: 0, serial: 5c
[vo/opengl/x11] Error code: 2, request code: 9b, minor code: 3

After that I installed gnome-mpv. When I play the video file it gives this error:

libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast

Thank you

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32272

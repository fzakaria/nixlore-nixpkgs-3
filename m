From: "l2dy" <l2dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv can't play video on darwin
Date: Sat, 01 Oct 2016 03:03:03 +0000
Message-ID: <19113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19113
X-GitHub-Login: l2dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
Playing: a.mkv
Fontconfig error: Cannot load default config file
[osd/libass] No usable fontconfig configuration file found, using fallback.
Fontconfig error: Cannot load default config file
 (+) Video --vid=1 (*) (h264)
 (+) Audio --aid=1 --alang=eng (*) (ac3)
Error opening/initializing the selected video_out (-vo) device.
Video: no video


Exiting... (Errors when loading file)
```
### Steps to reproduce
1. `nix-env -ib mpv`
2. `mpv a.mkv`
## Technical details

```
ProductName:    Mac OS X
ProductVersion: 10.12
BuildVersion:   16A323
nix-env (Nix) 1.11.4
"17.03pre92059.b3d7eae"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19113

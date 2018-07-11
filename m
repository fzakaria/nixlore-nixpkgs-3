From: "afraidofmusic" <afraidofmusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qutebrowser: H.264 videos don't work
Date: Wed, 11 Jul 2018 15:21:07 +0000
Message-ID: <43363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43363
X-GitHub-Login: afraidofmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
H.264 videos (at least in Youtube) don't work in Qutwbrowser.


### Steps to reproduce

1. Install Qutebrowser.
2. Go to https://www.quirksmode.org/html5/tests/video.html
3. You should see the H.264/MP4 video doesn't load but WebM and Ogg/Theora do.


## Technical details
```
qutebrowser v1.3.3
Backend: QtWebEngine (Chromium 61.0.3163.140)
CPython: 3.6.5
Qt: 5.10.1
PyQt: 5.10
```
Output of`nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.03.132835.e930c685d51 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43363

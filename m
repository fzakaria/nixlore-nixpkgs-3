From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: heavy screen flickering in recording
Date: Thu, 12 Jul 2018 20:49:43 +0000
Message-ID: <43434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43434
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

### SimpleScreenRecorder
WEBM encoding: https://www.youtube.com/watch?v=CWaLTsbx3AM

MKV encoding: https://www.youtube.com/watch?v=7KfrODboTco

### OBS

MOV x264 encoding: https://www.youtube.com/watch?v=4K5ZgvJut5Y

can you reproduce it? it's probably a hardware or driver issue.

### Steps to reproduce

1. install `nix-env -iA nixos.simplescreenrecorder`
2. record
3. view video

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.52, NixOS, 18.03.132803.2f06e04b74e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.03.132803.2f06e04b74e, nixos-hardware, unstable-18.09pre140958.696c6bed4e8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

- X11 / GNOME 3
- lenovo Thinkpad X230

    Vendor: Intel Open Source Technology Center (0x8086)
    Device: Mesa DRI Intel(R) Ivybridge Mobile  (0x166)
    Version: 17.3.6
    Accelerated: yes
    Video memory: 1536MB
    Unified memory: yes
    Preferred profile: core (0x1)
    Max core profile version: 4.2
    Max compat profile version: 3.0
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43434

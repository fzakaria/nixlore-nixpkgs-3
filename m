From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Files: can't show audio/video informations
Date: Tue, 08 Jan 2019 07:34:16 +0000
Message-ID: <53631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53631
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was able to reproduce it with MP3, WAV, WEBM, MP4. It probably happens with every file format.

![screenshot from 2019-01-08 08-26-46](https://user-images.githubusercontent.com/91113/50816072-b8643680-131f-11e9-847e-73bdb5abb649.png)

Maybe an optional dependency like ffmpeg is missing?

### Steps to reproduce

1. open GNOME Files
2. right click on audio or video file
3. click "Properties"
4. click on "Audio/Video" tab
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.90, NixOS, 18.09.1799.b9fa31cea0e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.09.1799.b9fa31cea0e, nixos-hardware, nixos-unstable-19.03pre162671.44b02b52ea6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53631

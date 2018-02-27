From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] libinput: 1.9.4 -> 1.10.0
Date: Tue, 27 Feb 2018 05:37:20 +0000
Message-ID: <35775.c368753549@nixpkgs.nixlore.dev>
In-Reply-To: <35775@nixpkgs.nixlore.dev>
References: <35775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35775#issuecomment-368753549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35775&attempt_id=ad03531f-62a4-42a4-9e3d-41ca38d45ae7)

Partial log (click to expand)
```
/nix/store/91lnssrna8lal9y4d56hlnryj3lqbn0g-libinput-1.10.0/libexec/libinput/libinput-measure-touch-size: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3"
/nix/store/91lnssrna8lal9y4d56hlnryj3lqbn0g-libinput-1.10.0/libexec/libinput/libinput-measure-touchpad-pressure: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3"
/nix/store/91lnssrna8lal9y4d56hlnryj3lqbn0g-libinput-1.10.0/libexec/libinput/libinput-measure-touchpad-tap: interpreter directive changed from "/usr/bin/python3" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/91lnssrna8lal9y4d56hlnryj3lqbn0g-libinput-1.10.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/zan9az8qi7mi7w8wcf2dqxz136q8frfl-libinput-1.10.0-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zan9az8qi7mi7w8wcf2dqxz136q8frfl-libinput-1.10.0-dev/lib
patching script interpreter paths in /nix/store/zan9az8qi7mi7w8wcf2dqxz136q8frfl-libinput-1.10.0-dev
checking for references to /build in /nix/store/zan9az8qi7mi7w8wcf2dqxz136q8frfl-libinput-1.10.0-dev...
/nix/store/91lnssrna8lal9y4d56hlnryj3lqbn0g-libinput-1.10.0
```

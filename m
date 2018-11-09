From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput-gestures: 2.38 -> 2.39
Date: Fri, 09 Nov 2018 20:11:35 +0000
Message-ID: <50062.c437481209@nixpkgs.nixlore.dev>
In-Reply-To: <50062@nixpkgs.nixlore.dev>
References: <50062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50062#issuecomment-437481209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50062&attempt_id=9741b116-0c22-4546-ad91-4f903014492b)

Attempted: libinput-gestures

Partial log (click to expand)
```
'README.md' -> '/nix/store/hpxvpwg2p71d9kdv835shplmxmidbl53-libinput-gestures-2.39/share/doc/libinput-gestures/README.md'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hpxvpwg2p71d9kdv835shplmxmidbl53-libinput-gestures-2.39
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hpxvpwg2p71d9kdv835shplmxmidbl53-libinput-gestures-2.39/bin
patching script interpreter paths in /nix/store/hpxvpwg2p71d9kdv835shplmxmidbl53-libinput-gestures-2.39
/nix/store/hpxvpwg2p71d9kdv835shplmxmidbl53-libinput-gestures-2.39/bin/libinput-gestures-setup: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/hpxvpwg2p71d9kdv835shplmxmidbl53-libinput-gestures-2.39/bin/libinput-gestures: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/hpxvpwg2p71d9kdv835shplmxmidbl53-libinput-gestures-2.39...
/nix/store/hpxvpwg2p71d9kdv835shplmxmidbl53-libinput-gestures-2.39
```

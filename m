From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libinput-gestures: 2.33 -> 2.38, fixup
Date: Thu, 18 Oct 2018 22:00:47 +0000
Message-ID: <48686.c431178868@nixpkgs.nixlore.dev>
In-Reply-To: <48686@nixpkgs.nixlore.dev>
References: <48686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48686#issuecomment-431178868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48686&attempt_id=a542b494-043f-4462-ab39-db5f524f8353)

Attempted: libinput-gestures

Partial log (click to expand)
```
'README.md' -> '/nix/store/79xgagndrz2kfhk2a6yb1v6c5i2pnjyv-libinput-gestures-2.38/share/doc/libinput-gestures/README.md'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/79xgagndrz2kfhk2a6yb1v6c5i2pnjyv-libinput-gestures-2.38
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/79xgagndrz2kfhk2a6yb1v6c5i2pnjyv-libinput-gestures-2.38/bin
patching script interpreter paths in /nix/store/79xgagndrz2kfhk2a6yb1v6c5i2pnjyv-libinput-gestures-2.38
/nix/store/79xgagndrz2kfhk2a6yb1v6c5i2pnjyv-libinput-gestures-2.38/bin/libinput-gestures-setup: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/79xgagndrz2kfhk2a6yb1v6c5i2pnjyv-libinput-gestures-2.38/bin/libinput-gestures: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/79xgagndrz2kfhk2a6yb1v6c5i2pnjyv-libinput-gestures-2.38...
/nix/store/79xgagndrz2kfhk2a6yb1v6c5i2pnjyv-libinput-gestures-2.38
```

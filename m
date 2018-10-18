From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libinput-gestures: 2.33 -> 2.38, fixup
Date: Thu, 18 Oct 2018 22:00:37 +0000
Message-ID: <48686.c431178821@nixpkgs.nixlore.dev>
In-Reply-To: <48686@nixpkgs.nixlore.dev>
References: <48686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48686#issuecomment-431178821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48686&attempt_id=33c08057-daee-48d0-8261-d948ad43f560)

Attempted: libinput-gestures

Partial log (click to expand)
```
'README.md' -> '/nix/store/wjcq7fxcax1vd090zac44hpraql8q133-libinput-gestures-2.38/share/doc/libinput-gestures/README.md'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wjcq7fxcax1vd090zac44hpraql8q133-libinput-gestures-2.38
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wjcq7fxcax1vd090zac44hpraql8q133-libinput-gestures-2.38/bin
patching script interpreter paths in /nix/store/wjcq7fxcax1vd090zac44hpraql8q133-libinput-gestures-2.38
/nix/store/wjcq7fxcax1vd090zac44hpraql8q133-libinput-gestures-2.38/bin/libinput-gestures: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
/nix/store/wjcq7fxcax1vd090zac44hpraql8q133-libinput-gestures-2.38/bin/libinput-gestures-setup: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wjcq7fxcax1vd090zac44hpraql8q133-libinput-gestures-2.38...
/nix/store/wjcq7fxcax1vd090zac44hpraql8q133-libinput-gestures-2.38
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput-gestures: 2.38 -> 2.39
Date: Fri, 09 Nov 2018 20:11:10 +0000
Message-ID: <50062.c437481116@nixpkgs.nixlore.dev>
In-Reply-To: <50062@nixpkgs.nixlore.dev>
References: <50062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50062#issuecomment-437481116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50062&attempt_id=30bd038d-1b5f-4d3b-ab62-ab94e67de6bf)

Attempted: libinput-gestures

Partial log (click to expand)
```
'README.md' -> '/nix/store/k7svhjkd4clwkc0zg032gggh0sqab00m-libinput-gestures-2.39/share/doc/libinput-gestures/README.md'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k7svhjkd4clwkc0zg032gggh0sqab00m-libinput-gestures-2.39
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k7svhjkd4clwkc0zg032gggh0sqab00m-libinput-gestures-2.39/bin
patching script interpreter paths in /nix/store/k7svhjkd4clwkc0zg032gggh0sqab00m-libinput-gestures-2.39
/nix/store/k7svhjkd4clwkc0zg032gggh0sqab00m-libinput-gestures-2.39/bin/libinput-gestures: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
/nix/store/k7svhjkd4clwkc0zg032gggh0sqab00m-libinput-gestures-2.39/bin/libinput-gestures-setup: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/k7svhjkd4clwkc0zg032gggh0sqab00m-libinput-gestures-2.39...
/nix/store/k7svhjkd4clwkc0zg032gggh0sqab00m-libinput-gestures-2.39
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 2017-12-14 -> 0.1
Date: Wed, 07 Mar 2018 18:45:56 +0000
Message-ID: <36440.c371241800@nixpkgs.nixlore.dev>
In-Reply-To: <36440@nixpkgs.nixlore.dev>
References: <36440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36440#issuecomment-371241800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36440&attempt_id=6307e588-3566-4376-8e81-cc60c565fdc7)

Partial log (click to expand)
```
wrapping `/nix/store/fd37cw2xxhn19makl86agvxa5lx1vfnw-iwd-0.1/bin/wps-cancel'...
shrinking RPATHs of ELF executables and libraries in /nix/store/fd37cw2xxhn19makl86agvxa5lx1vfnw-iwd-0.1
shrinking /nix/store/fd37cw2xxhn19makl86agvxa5lx1vfnw-iwd-0.1/libexec/iwd
shrinking /nix/store/fd37cw2xxhn19makl86agvxa5lx1vfnw-iwd-0.1/bin/iwmon
shrinking /nix/store/fd37cw2xxhn19makl86agvxa5lx1vfnw-iwd-0.1/bin/iwctl
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fd37cw2xxhn19makl86agvxa5lx1vfnw-iwd-0.1/libexec  /nix/store/fd37cw2xxhn19makl86agvxa5lx1vfnw-iwd-0.1/bin 
patching script interpreter paths in /nix/store/fd37cw2xxhn19makl86agvxa5lx1vfnw-iwd-0.1
checking for references to /tmp/nix-build-iwd-0.1.drv-0 in /nix/store/fd37cw2xxhn19makl86agvxa5lx1vfnw-iwd-0.1...
/nix/store/fd37cw2xxhn19makl86agvxa5lx1vfnw-iwd-0.1
```

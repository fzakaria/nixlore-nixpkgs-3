From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.4.10 -> 1.5.0
Date: Fri, 09 Mar 2018 16:19:01 +0000
Message-ID: <36598.c371860471@nixpkgs.nixlore.dev>
In-Reply-To: <36598@nixpkgs.nixlore.dev>
References: <36598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36598#issuecomment-371860471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36598&attempt_id=b6c76774-55f3-445d-aa8e-2a0542109b76)

Partial log (click to expand)
```
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x2y5j7hpi1l37xp5i8zkvvr8iiwc0apx-imlib2-1.5.0/lib 
patching script interpreter paths in /nix/store/x2y5j7hpi1l37xp5i8zkvvr8iiwc0apx-imlib2-1.5.0
checking for references to /tmp/nix-build-imlib2-1.5.0.drv-0 in /nix/store/x2y5j7hpi1l37xp5i8zkvvr8iiwc0apx-imlib2-1.5.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/r2kxw8hvq49ihwmywilcfyls19nrwx9k-imlib2-1.5.0-dev
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r2kxw8hvq49ihwmywilcfyls19nrwx9k-imlib2-1.5.0-dev/lib  /nix/store/r2kxw8hvq49ihwmywilcfyls19nrwx9k-imlib2-1.5.0-dev/bin 
patching script interpreter paths in /nix/store/r2kxw8hvq49ihwmywilcfyls19nrwx9k-imlib2-1.5.0-dev
/nix/store/r2kxw8hvq49ihwmywilcfyls19nrwx9k-imlib2-1.5.0-dev/bin/imlib2-config: interpreter directive changed from "/bin/sh" to "/nix/store/vv3xi0yh8wfl8j2dd6nj5p7adskpgbdp-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-imlib2-1.5.0.drv-0 in /nix/store/r2kxw8hvq49ihwmywilcfyls19nrwx9k-imlib2-1.5.0-dev...
```

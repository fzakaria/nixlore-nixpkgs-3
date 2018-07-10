From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pstoedit: patch to ensure gs-9.22 compatibilty
Date: Tue, 10 Jul 2018 22:48:09 +0000
Message-ID: <43280.c403990113@nixpkgs.nixlore.dev>
In-Reply-To: <43280@nixpkgs.nixlore.dev>
References: <43280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43280#issuecomment-403990113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43280&attempt_id=42d76931-3d5e-461d-9f03-8da2f060cacf)

Attempted: pstoedit

Partial log (click to expand)
```
gzipping man pages under /nix/store/vdi0rb0bcf1arwp671kasfy3vx79r3px-pstoedit-3.73/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vdi0rb0bcf1arwp671kasfy3vx79r3px-pstoedit-3.73/lib  /nix/store/vdi0rb0bcf1arwp671kasfy3vx79r3px-pstoedit-3.73/bin 
patching script interpreter paths in /nix/store/vdi0rb0bcf1arwp671kasfy3vx79r3px-pstoedit-3.73
checking for references to /tmp/nix-build-pstoedit-3.73.drv-0 in /nix/store/vdi0rb0bcf1arwp671kasfy3vx79r3px-pstoedit-3.73...
shrinking RPATHs of ELF executables and libraries in /nix/store/m6vf4bs02wa0dyl2a840pyqpsjnsm9xm-pstoedit-3.73-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6vf4bs02wa0dyl2a840pyqpsjnsm9xm-pstoedit-3.73-dev/lib 
patching script interpreter paths in /nix/store/m6vf4bs02wa0dyl2a840pyqpsjnsm9xm-pstoedit-3.73-dev
checking for references to /tmp/nix-build-pstoedit-3.73.drv-0 in /nix/store/m6vf4bs02wa0dyl2a840pyqpsjnsm9xm-pstoedit-3.73-dev...
```

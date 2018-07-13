From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s4cmd: init at 2.0.1
Date: Fri, 13 Jul 2018 03:10:30 +0000
Message-ID: <43459.c404712753@nixpkgs.nixlore.dev>
In-Reply-To: <43459@nixpkgs.nixlore.dev>
References: <43459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43459#issuecomment-404712753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43459&attempt_id=d65be505-b27e-4eac-9815-6bc3599d3b37)

Attempted: s4cmd

Partial log (click to expand)
```
Successfully installed s4cmd-2.0.1
/tmp/nix-build-s4cmd-2.0.1.drv-0/s4cmd-2.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sb491z9c96si534nswwwgf1pn3yjs770-s4cmd-2.0.1
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sb491z9c96si534nswwwgf1pn3yjs770-s4cmd-2.0.1/lib  /nix/store/sb491z9c96si534nswwwgf1pn3yjs770-s4cmd-2.0.1/bin 
patching script interpreter paths in /nix/store/sb491z9c96si534nswwwgf1pn3yjs770-s4cmd-2.0.1
checking for references to /tmp/nix-build-s4cmd-2.0.1.drv-0 in /nix/store/sb491z9c96si534nswwwgf1pn3yjs770-s4cmd-2.0.1...
wrapping `/nix/store/sb491z9c96si534nswwwgf1pn3yjs770-s4cmd-2.0.1/bin/s4cmd.py'...
/nix/store/sb491z9c96si534nswwwgf1pn3yjs770-s4cmd-2.0.1
```

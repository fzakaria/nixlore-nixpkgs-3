From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyx: init at 2.0.4
Date: Sat, 07 Jul 2018 15:02:47 +0000
Message-ID: <43139.c403221786@nixpkgs.nixlore.dev>
In-Reply-To: <43139@nixpkgs.nixlore.dev>
References: <43139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43139#issuecomment-403221786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43139&attempt_id=9abfa740-b2ea-47fd-a5e6-1b391fe7a8d3)

Attempted: nyx

Partial log (click to expand)
```
Successfully installed nyx-2.0.4
/build/nyx-2.0.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/midx319llvzxkaxs4i1gj5kga1dgz766-nyx-2.0.4
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/midx319llvzxkaxs4i1gj5kga1dgz766-nyx-2.0.4/lib  /nix/store/midx319llvzxkaxs4i1gj5kga1dgz766-nyx-2.0.4/bin
patching script interpreter paths in /nix/store/midx319llvzxkaxs4i1gj5kga1dgz766-nyx-2.0.4
checking for references to /build in /nix/store/midx319llvzxkaxs4i1gj5kga1dgz766-nyx-2.0.4...
wrapping `/nix/store/midx319llvzxkaxs4i1gj5kga1dgz766-nyx-2.0.4/bin/nyx'...
/nix/store/midx319llvzxkaxs4i1gj5kga1dgz766-nyx-2.0.4
```

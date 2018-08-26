From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udunits: 2.2.26 -> 2.2.27.6
Date: Sun, 26 Aug 2018 20:16:04 +0000
Message-ID: <45660.c416067957@nixpkgs.nixlore.dev>
In-Reply-To: <45660@nixpkgs.nixlore.dev>
References: <45660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45660#issuecomment-416067957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45660&attempt_id=283ba197-06a9-4add-8585-2b0761e17ee2)

Attempted: udunits

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/avl9krj5gk88vfh11lkmh923y61szxd6-udunits-2.2.27.6
shrinking /nix/store/avl9krj5gk88vfh11lkmh923y61szxd6-udunits-2.2.27.6/bin/udunits2
shrinking /nix/store/avl9krj5gk88vfh11lkmh923y61szxd6-udunits-2.2.27.6/lib/libudunits2.so.0.1.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/avl9krj5gk88vfh11lkmh923y61szxd6-udunits-2.2.27.6/lib  /nix/store/avl9krj5gk88vfh11lkmh923y61szxd6-udunits-2.2.27.6/bin
patching script interpreter paths in /nix/store/avl9krj5gk88vfh11lkmh923y61szxd6-udunits-2.2.27.6
checking for references to /build in /nix/store/avl9krj5gk88vfh11lkmh923y61szxd6-udunits-2.2.27.6...
/nix/store/avl9krj5gk88vfh11lkmh923y61szxd6-udunits-2.2.27.6
```

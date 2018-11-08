From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unshield: 1.4.2 -> 1.4.3
Date: Thu, 08 Nov 2018 20:53:15 +0000
Message-ID: <49941.c437151694@nixpkgs.nixlore.dev>
In-Reply-To: <49941@nixpkgs.nixlore.dev>
References: <49941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49941#issuecomment-437151694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49941&attempt_id=ad73b282-4987-4b6b-91cf-ef7ae5f73eb8)

Attempted: unshield

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hqqayli01gnlardys3gxhqngpszv3bxj-unshield-1.4.3
shrinking /nix/store/hqqayli01gnlardys3gxhqngpszv3bxj-unshield-1.4.3/bin/unshield
shrinking /nix/store/hqqayli01gnlardys3gxhqngpszv3bxj-unshield-1.4.3/lib/libunshield.so.0.0.0
gzipping man pages under /nix/store/hqqayli01gnlardys3gxhqngpszv3bxj-unshield-1.4.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hqqayli01gnlardys3gxhqngpszv3bxj-unshield-1.4.3/lib  /nix/store/hqqayli01gnlardys3gxhqngpszv3bxj-unshield-1.4.3/bin
patching script interpreter paths in /nix/store/hqqayli01gnlardys3gxhqngpszv3bxj-unshield-1.4.3
checking for references to /build in /nix/store/hqqayli01gnlardys3gxhqngpszv3bxj-unshield-1.4.3...
/nix/store/hqqayli01gnlardys3gxhqngpszv3bxj-unshield-1.4.3
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-pw-mgr: 2.3.2 -> 2.3.3
Date: Sat, 14 Jul 2018 18:59:06 +0000
Message-ID: <43533.c405043112@nixpkgs.nixlore.dev>
In-Reply-To: <43533@nixpkgs.nixlore.dev>
References: <43533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43533#issuecomment-405043112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43533&attempt_id=84c28358-3c37-4e11-8a94-aed52f502d98)

Attempted: gnu-pw-mgr

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sml5j30gdxmidsvv6p2lxqg3wh2l5k3s-gnu-pw-mgr-2.3.3
shrinking /nix/store/sml5j30gdxmidsvv6p2lxqg3wh2l5k3s-gnu-pw-mgr-2.3.3/bin/gnu-pw-mgr
shrinking /nix/store/sml5j30gdxmidsvv6p2lxqg3wh2l5k3s-gnu-pw-mgr-2.3.3/bin/sort-pw-cfg
gzipping man pages under /nix/store/sml5j30gdxmidsvv6p2lxqg3wh2l5k3s-gnu-pw-mgr-2.3.3/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sml5j30gdxmidsvv6p2lxqg3wh2l5k3s-gnu-pw-mgr-2.3.3/bin
patching script interpreter paths in /nix/store/sml5j30gdxmidsvv6p2lxqg3wh2l5k3s-gnu-pw-mgr-2.3.3
checking for references to /build in /nix/store/sml5j30gdxmidsvv6p2lxqg3wh2l5k3s-gnu-pw-mgr-2.3.3...
/nix/store/sml5j30gdxmidsvv6p2lxqg3wh2l5k3s-gnu-pw-mgr-2.3.3
```

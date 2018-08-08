From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdp: 1.0.12 -> 1.0.13
Date: Wed, 08 Aug 2018 19:46:39 +0000
Message-ID: <44747.c411529284@nixpkgs.nixlore.dev>
In-Reply-To: <44747@nixpkgs.nixlore.dev>
References: <44747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44747#issuecomment-411529284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44747&attempt_id=76352207-3763-4eec-94ac-a48f88fb80e1)

Attempted: mdp

Partial log (click to expand)
```
install -m 644 mdp.1 /nix/store/8z8hgiwnavd342x3gy86vmr2q074lxmd-mdp-1.0.13/share/man/man1/mdp.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8z8hgiwnavd342x3gy86vmr2q074lxmd-mdp-1.0.13
shrinking /nix/store/8z8hgiwnavd342x3gy86vmr2q074lxmd-mdp-1.0.13/bin/mdp
gzipping man pages under /nix/store/8z8hgiwnavd342x3gy86vmr2q074lxmd-mdp-1.0.13/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8z8hgiwnavd342x3gy86vmr2q074lxmd-mdp-1.0.13/bin
patching script interpreter paths in /nix/store/8z8hgiwnavd342x3gy86vmr2q074lxmd-mdp-1.0.13
checking for references to /build in /nix/store/8z8hgiwnavd342x3gy86vmr2q074lxmd-mdp-1.0.13...
/nix/store/8z8hgiwnavd342x3gy86vmr2q074lxmd-mdp-1.0.13
```

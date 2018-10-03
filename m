From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inadyn: 2.4 -> 2.5
Date: Wed, 03 Oct 2018 17:42:05 +0000
Message-ID: <47784.c426729842@nixpkgs.nixlore.dev>
In-Reply-To: <47784@nixpkgs.nixlore.dev>
References: <47784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47784#issuecomment-426729842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47784&attempt_id=ec018a17-31b6-4954-8f7a-4b781763318a)

Attempted: inadyn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j53qbi8pm8c7sqgd180qxwmdy2lhj4pd-inadyn-2.5
shrinking /nix/store/j53qbi8pm8c7sqgd180qxwmdy2lhj4pd-inadyn-2.5/sbin/inadyn
gzipping man pages under /nix/store/j53qbi8pm8c7sqgd180qxwmdy2lhj4pd-inadyn-2.5/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j53qbi8pm8c7sqgd180qxwmdy2lhj4pd-inadyn-2.5/sbin
patching script interpreter paths in /nix/store/j53qbi8pm8c7sqgd180qxwmdy2lhj4pd-inadyn-2.5
checking for references to /build in /nix/store/j53qbi8pm8c7sqgd180qxwmdy2lhj4pd-inadyn-2.5...
moving /nix/store/j53qbi8pm8c7sqgd180qxwmdy2lhj4pd-inadyn-2.5/sbin/* to /nix/store/j53qbi8pm8c7sqgd180qxwmdy2lhj4pd-inadyn-2.5/bin
/nix/store/j53qbi8pm8c7sqgd180qxwmdy2lhj4pd-inadyn-2.5
```

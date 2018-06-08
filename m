From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] detox: fix missing safe.tbl
Date: Fri, 08 Jun 2018 10:51:01 +0000
Message-ID: <41671.c395725099@nixpkgs.nixlore.dev>
In-Reply-To: <41671@nixpkgs.nixlore.dev>
References: <41671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41671#issuecomment-395725099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41671&attempt_id=ee13a2d8-d882-46df-b912-ddac619098aa)

Attempted: detox

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9q1gqbh3105j6bd5ynpn2cn94l7axdc1-detox-1.2.0
shrinking /nix/store/9q1gqbh3105j6bd5ynpn2cn94l7axdc1-detox-1.2.0/bin/inline-detox
shrinking /nix/store/9q1gqbh3105j6bd5ynpn2cn94l7axdc1-detox-1.2.0/bin/detox
gzipping man pages under /nix/store/9q1gqbh3105j6bd5ynpn2cn94l7axdc1-detox-1.2.0/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9q1gqbh3105j6bd5ynpn2cn94l7axdc1-detox-1.2.0/bin
patching script interpreter paths in /nix/store/9q1gqbh3105j6bd5ynpn2cn94l7axdc1-detox-1.2.0
checking for references to /build in /nix/store/9q1gqbh3105j6bd5ynpn2cn94l7axdc1-detox-1.2.0...
/nix/store/9q1gqbh3105j6bd5ynpn2cn94l7axdc1-detox-1.2.0
```

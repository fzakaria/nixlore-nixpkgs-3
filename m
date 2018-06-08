From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcraw: 9.27.0 -> 9.28.0
Date: Fri, 08 Jun 2018 17:17:11 +0000
Message-ID: <41716.c395827916@nixpkgs.nixlore.dev>
In-Reply-To: <41716@nixpkgs.nixlore.dev>
References: <41716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41716#issuecomment-395827916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41716&attempt_id=d5e092d4-b7df-4efd-8b6f-e2e3a47b9629)

Attempted: dcraw

Partial log (click to expand)
```
make: Nothing to be done for 'install'.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gvnmxqrw8lsimsaf57p7zdlxy7haj81v-dcraw-9.28.0
shrinking /nix/store/gvnmxqrw8lsimsaf57p7zdlxy7haj81v-dcraw-9.28.0/bin/dcraw
gzipping man pages under /nix/store/gvnmxqrw8lsimsaf57p7zdlxy7haj81v-dcraw-9.28.0/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gvnmxqrw8lsimsaf57p7zdlxy7haj81v-dcraw-9.28.0/bin
patching script interpreter paths in /nix/store/gvnmxqrw8lsimsaf57p7zdlxy7haj81v-dcraw-9.28.0
checking for references to /build in /nix/store/gvnmxqrw8lsimsaf57p7zdlxy7haj81v-dcraw-9.28.0...
/nix/store/gvnmxqrw8lsimsaf57p7zdlxy7haj81v-dcraw-9.28.0
```

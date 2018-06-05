From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opendune: init at 0.9
Date: Tue, 05 Jun 2018 16:10:09 +0000
Message-ID: <41415.c394768501@nixpkgs.nixlore.dev>
In-Reply-To: <41415@nixpkgs.nixlore.dev>
References: <41415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41415#issuecomment-394768501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41415&attempt_id=b6a2162f-2908-4524-88f0-6e07d10ffd08)

Attempted: opendune

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/objs/release'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ym7bvnnb5kib71qh8zqmn21q0d19s6j2-opendune-0.9
shrinking /nix/store/ym7bvnnb5kib71qh8zqmn21q0d19s6j2-opendune-0.9/bin/opendune
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ym7bvnnb5kib71qh8zqmn21q0d19s6j2-opendune-0.9/bin
patching script interpreter paths in /nix/store/ym7bvnnb5kib71qh8zqmn21q0d19s6j2-opendune-0.9
checking for references to /build in /nix/store/ym7bvnnb5kib71qh8zqmn21q0d19s6j2-opendune-0.9...
/nix/store/ym7bvnnb5kib71qh8zqmn21q0d19s6j2-opendune-0.9
```

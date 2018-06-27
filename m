From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pHash: init at 0.9.4
Date: Wed, 27 Jun 2018 20:16:40 +0000
Message-ID: <42546.c400814767@nixpkgs.nixlore.dev>
In-Reply-To: <42546@nixpkgs.nixlore.dev>
References: <42546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42546#issuecomment-400814767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42546&attempt_id=ce1dcd0a-d90f-4be8-9d8e-08cc9ee95e09)

Attempted: phash

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c1d2k0szbs4srwpm0pswsxzfawzwb514-pHash-0.9.4
shrinking /nix/store/c1d2k0szbs4srwpm0pswsxzfawzwb514-pHash-0.9.4/lib/libpHash.so.0.0.0
/nix/store/c1d2k0szbs4srwpm0pswsxzfawzwb514-pHash-0.9.4
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c1d2k0szbs4srwpm0pswsxzfawzwb514-pHash-0.9.4/lib
patching script interpreter paths in /nix/store/c1d2k0szbs4srwpm0pswsxzfawzwb514-pHash-0.9.4
checking for references to /build in /nix/store/c1d2k0szbs4srwpm0pswsxzfawzwb514-pHash-0.9.4...
```

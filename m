From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for GMP + prebuilt mobile
Date: Thu, 14 Jun 2018 22:12:28 +0000
Message-ID: <42037.c397454290@nixpkgs.nixlore.dev>
In-Reply-To: <42037@nixpkgs.nixlore.dev>
References: <42037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42037#issuecomment-397454290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42037&attempt_id=36cf3773-1bc4-4e78-8df4-48f3187ba674)

Attempted: gmp

Partial log (click to expand)
```
checking for references to /build in /nix/store/59wrbxhywf32g8ic45d4v3yw1a0byjvh-gmp-6.1.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/g3406b512n2fd9izwkik7syjriadp7ma-gmp-6.1.2-dev
strip is /nix/store/3c42aixy417vmgs0h5yl5806zx81qz8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g3406b512n2fd9izwkik7syjriadp7ma-gmp-6.1.2-dev
checking for references to /build in /nix/store/g3406b512n2fd9izwkik7syjriadp7ma-gmp-6.1.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/cawzp1g6f3qdg6lfd3f8lls9kda4v0k2-gmp-6.1.2-info
strip is /nix/store/3c42aixy417vmgs0h5yl5806zx81qz8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cawzp1g6f3qdg6lfd3f8lls9kda4v0k2-gmp-6.1.2-info
checking for references to /build in /nix/store/cawzp1g6f3qdg6lfd3f8lls9kda4v0k2-gmp-6.1.2-info...
/nix/store/59wrbxhywf32g8ic45d4v3yw1a0byjvh-gmp-6.1.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.20.2 -> 1.20.3
Date: Thu, 14 Jun 2018 13:45:32 +0000
Message-ID: <41999.c397301250@nixpkgs.nixlore.dev>
In-Reply-To: <41999@nixpkgs.nixlore.dev>
References: <41999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41999#issuecomment-397301250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41999&attempt_id=973378cc-4db4-4ca6-a000-30cdfeadb0a0)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/install -c -m 644 libuv.pc '/nix/store/mzgmpnmb4zvrh5kj5kybca7hb6mj2b00-libuv-1.20.3/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mzgmpnmb4zvrh5kj5kybca7hb6mj2b00-libuv-1.20.3
shrinking /nix/store/mzgmpnmb4zvrh5kj5kybca7hb6mj2b00-libuv-1.20.3/lib/libuv.so.1.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mzgmpnmb4zvrh5kj5kybca7hb6mj2b00-libuv-1.20.3/lib
patching script interpreter paths in /nix/store/mzgmpnmb4zvrh5kj5kybca7hb6mj2b00-libuv-1.20.3
checking for references to /build in /nix/store/mzgmpnmb4zvrh5kj5kybca7hb6mj2b00-libuv-1.20.3...
/nix/store/mzgmpnmb4zvrh5kj5kybca7hb6mj2b00-libuv-1.20.3
```

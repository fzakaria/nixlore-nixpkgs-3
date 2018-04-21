From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell Packages: Use correct version of indexed-list-literals for vector-sized-1.0.0.0
Date: Sat, 21 Apr 2018 06:15:00 +0000
Message-ID: <39265.c383271070@nixpkgs.nixlore.dev>
In-Reply-To: <39265@nixpkgs.nixlore.dev>
References: <39265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39265#issuecomment-383271070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39265&attempt_id=eeb2f5a7-c9d1-4da7-85cb-c0120a889720)

Attempted: haskellPackages.vector-sized_1_0_0_0

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q3h3zm32rafs2ps0q4m59qsnm2bi1xrf-vector-sized-1.0.0.0/lib
patching script interpreter paths in /nix/store/q3h3zm32rafs2ps0q4m59qsnm2bi1xrf-vector-sized-1.0.0.0
checking for references to /build in /nix/store/q3h3zm32rafs2ps0q4m59qsnm2bi1xrf-vector-sized-1.0.0.0...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/xw1mjlh48li7k6wn06hk3ypv9bjsydzl-vector-sized-1.0.0.0-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xw1mjlh48li7k6wn06hk3ypv9bjsydzl-vector-sized-1.0.0.0-doc
checking for references to /build in /nix/store/xw1mjlh48li7k6wn06hk3ypv9bjsydzl-vector-sized-1.0.0.0-doc...
/nix/store/q3h3zm32rafs2ps0q4m59qsnm2bi1xrf-vector-sized-1.0.0.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.base-compat-batteries: fix bad dependency
Date: Fri, 27 Apr 2018 10:36:56 +0000
Message-ID: <39456.c384933326@nixpkgs.nixlore.dev>
In-Reply-To: <39456@nixpkgs.nixlore.dev>
References: <39456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39456#issuecomment-384933326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39456&attempt_id=6181f399-a04a-4672-a543-2fdc9d6453d4)

Attempted: haskellPackages.base-compat-batteries

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3n3v05nkh6h7b42vl897avbw89gcxbdr-base-compat-batteries-0.10.1/lib
patching script interpreter paths in /nix/store/3n3v05nkh6h7b42vl897avbw89gcxbdr-base-compat-batteries-0.10.1
checking for references to /build in /nix/store/3n3v05nkh6h7b42vl897avbw89gcxbdr-base-compat-batteries-0.10.1...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/gp70y21b63dh7ai05v0322iz6sizfn97-base-compat-batteries-0.10.1-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gp70y21b63dh7ai05v0322iz6sizfn97-base-compat-batteries-0.10.1-doc
checking for references to /build in /nix/store/gp70y21b63dh7ai05v0322iz6sizfn97-base-compat-batteries-0.10.1-doc...
/nix/store/3n3v05nkh6h7b42vl897avbw89gcxbdr-base-compat-batteries-0.10.1
```

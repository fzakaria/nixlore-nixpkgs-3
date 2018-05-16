From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd,dtools,dub: 2.079.0 -> 2.079.1 and wrap ldc2 binary with $CC
Date: Wed, 16 May 2018 17:21:29 +0000
Message-ID: <40228.c389598763@nixpkgs.nixlore.dev>
In-Reply-To: <40228@nixpkgs.nixlore.dev>
References: <40228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40228#issuecomment-389598763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40228&attempt_id=7895ad9b-014b-48b8-a7b0-ab5eed217af5)

Attempted: dmd, dtools, dub, ldc

Partial log (click to expand)
```

Total Test time (real) =  16.05 sec
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0hj4zi4v1hfhcclh3zxhlykrx3g8frzg-ldcUnittests-0.17.5
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0hj4zi4v1hfhcclh3zxhlykrx3g8frzg-ldcUnittests-0.17.5
checking for references to /build in /nix/store/0hj4zi4v1hfhcclh3zxhlykrx3g8frzg-ldcUnittests-0.17.5...
warning: path '/nix/store/0hj4zi4v1hfhcclh3zxhlykrx3g8frzg-ldcUnittests-0.17.5' claims to be content-addressed but isn't
error: unexpected end-of-file
```

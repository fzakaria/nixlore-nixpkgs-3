From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfilezilla: 0.12.2 -> 0.12.3
Date: Thu, 14 Jun 2018 11:55:52 +0000
Message-ID: <42001.c397268351@nixpkgs.nixlore.dev>
In-Reply-To: <42001@nixpkgs.nixlore.dev>
References: <42001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42001#issuecomment-397268351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42001&attempt_id=09b8ce5e-c51f-477b-b078-205a78d51e6f)

Attempted: libfilezilla

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libfilezilla-0.12.3/tests'
make[1]: Leaving directory '/build/libfilezilla-0.12.3/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/60n07fq8wygbzbkca0y0sph6317md05j-libfilezilla-0.12.3
shrinking /nix/store/60n07fq8wygbzbkca0y0sph6317md05j-libfilezilla-0.12.3/lib/libfilezilla.so.0.0.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/60n07fq8wygbzbkca0y0sph6317md05j-libfilezilla-0.12.3/lib
patching script interpreter paths in /nix/store/60n07fq8wygbzbkca0y0sph6317md05j-libfilezilla-0.12.3
checking for references to /build in /nix/store/60n07fq8wygbzbkca0y0sph6317md05j-libfilezilla-0.12.3...
/nix/store/60n07fq8wygbzbkca0y0sph6317md05j-libfilezilla-0.12.3
```

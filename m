From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] di: 4.45 -> 4.46
Date: Tue, 01 May 2018 00:42:23 +0000
Message-ID: <39781.c385570522@nixpkgs.nixlore.dev>
In-Reply-To: <39781@nixpkgs.nixlore.dev>
References: <39781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39781#issuecomment-385570522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39781&attempt_id=78d4f50a-a388-48f3-b337-3a321481483e)

Attempted: di

Partial log (click to expand)
```
make[1]: Leaving directory '/build/di-4.46'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8vbvsrd7iwc19w4p86ydkmr9bxb2nnpj-di-4.46
shrinking /nix/store/8vbvsrd7iwc19w4p86ydkmr9bxb2nnpj-di-4.46/bin/di
gzipping man pages under /nix/store/8vbvsrd7iwc19w4p86ydkmr9bxb2nnpj-di-4.46/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
/nix/store/8vbvsrd7iwc19w4p86ydkmr9bxb2nnpj-di-4.46
stripping (with command strip and flags -S) in /nix/store/8vbvsrd7iwc19w4p86ydkmr9bxb2nnpj-di-4.46/bin
patching script interpreter paths in /nix/store/8vbvsrd7iwc19w4p86ydkmr9bxb2nnpj-di-4.46
checking for references to /build in /nix/store/8vbvsrd7iwc19w4p86ydkmr9bxb2nnpj-di-4.46...
```

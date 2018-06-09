From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcsh: patch to fix w/musl
Date: Sat, 09 Jun 2018 08:05:51 +0000
Message-ID: <41740.c395949877@nixpkgs.nixlore.dev>
In-Reply-To: <41740@nixpkgs.nixlore.dev>
References: <41740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41740#issuecomment-395949877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41740&attempt_id=905f4013-faf3-4050-879c-777500a74f78)

Attempted: tcsh

Partial log (click to expand)
```
chmod 755 /nix/store/hd8lgn00m69g47mxycah13xm547l51hb-tcsh-6.20.00/bin/tcsh
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hd8lgn00m69g47mxycah13xm547l51hb-tcsh-6.20.00
shrinking /nix/store/hd8lgn00m69g47mxycah13xm547l51hb-tcsh-6.20.00/bin/tcsh
gzipping man pages under /nix/store/hd8lgn00m69g47mxycah13xm547l51hb-tcsh-6.20.00/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hd8lgn00m69g47mxycah13xm547l51hb-tcsh-6.20.00/bin
patching script interpreter paths in /nix/store/hd8lgn00m69g47mxycah13xm547l51hb-tcsh-6.20.00
checking for references to /build in /nix/store/hd8lgn00m69g47mxycah13xm547l51hb-tcsh-6.20.00...
/nix/store/hd8lgn00m69g47mxycah13xm547l51hb-tcsh-6.20.00
```

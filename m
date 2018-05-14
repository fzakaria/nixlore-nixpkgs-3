From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstrm: 0.3.2 -> 0.4.0
Date: Mon, 14 May 2018 10:28:30 +0000
Message-ID: <40489.c388770826@nixpkgs.nixlore.dev>
In-Reply-To: <40489@nixpkgs.nixlore.dev>
References: <40489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40489#issuecomment-388770826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40489&attempt_id=40a95d13-8c53-4fe5-b707-51cf3b60b12c)

Attempted: fstrm

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dpyfbpzw7lnv16awaa0x926k9kjbbkcv-fstrm-0.4.0/lib
patching script interpreter paths in /nix/store/dpyfbpzw7lnv16awaa0x926k9kjbbkcv-fstrm-0.4.0
checking for references to /build in /nix/store/dpyfbpzw7lnv16awaa0x926k9kjbbkcv-fstrm-0.4.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/hgcxyjb1hdjh0pb42ymwb7siiz3z2rk9-fstrm-0.4.0-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hgcxyjb1hdjh0pb42ymwb7siiz3z2rk9-fstrm-0.4.0-dev/lib
patching script interpreter paths in /nix/store/hgcxyjb1hdjh0pb42ymwb7siiz3z2rk9-fstrm-0.4.0-dev
checking for references to /build in /nix/store/hgcxyjb1hdjh0pb42ymwb7siiz3z2rk9-fstrm-0.4.0-dev...
/nix/store/p9y2vcrsa056xibh0y1xaz750mdcc5yq-fstrm-0.4.0-bin
```

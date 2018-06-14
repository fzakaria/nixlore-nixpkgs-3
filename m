From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3backer: 1.4.3 -> 1.5.0
Date: Thu, 14 Jun 2018 04:22:15 +0000
Message-ID: <41959.c397166096@nixpkgs.nixlore.dev>
In-Reply-To: <41959@nixpkgs.nixlore.dev>
References: <41959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41959#issuecomment-397166096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41959&attempt_id=b6c4a0d3-9fe0-4ad3-9022-a0376fef9a85)

Attempted: s3backer

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/msb7y88skyhammld7529sm95v3kk171w-s3backer-1.5.0
shrinking /nix/store/msb7y88skyhammld7529sm95v3kk171w-s3backer-1.5.0/bin/s3backer
gzipping man pages under /nix/store/msb7y88skyhammld7529sm95v3kk171w-s3backer-1.5.0/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/msb7y88skyhammld7529sm95v3kk171w-s3backer-1.5.0/bin
patching script interpreter paths in /nix/store/msb7y88skyhammld7529sm95v3kk171w-s3backer-1.5.0
checking for references to /build in /nix/store/msb7y88skyhammld7529sm95v3kk171w-s3backer-1.5.0...
/nix/store/msb7y88skyhammld7529sm95v3kk171w-s3backer-1.5.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckbcomp: 1.133 -> 1.187
Date: Sun, 25 Nov 2018 00:38:54 +0000
Message-ID: <51003.c441406420@nixpkgs.nixlore.dev>
In-Reply-To: <51003@nixpkgs.nixlore.dev>
References: <51003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51003#issuecomment-441406420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51003&attempt_id=ae686392-73b9-4e4d-9f8b-cec1b57d5bda)

Attempted: ckbcomp

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v8x8lf1rvvz6197009qrzrm5cjrls1xl-ckbcomp-1.187
gzipping man pages under /nix/store/v8x8lf1rvvz6197009qrzrm5cjrls1xl-ckbcomp-1.187/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v8x8lf1rvvz6197009qrzrm5cjrls1xl-ckbcomp-1.187/bin
patching script interpreter paths in /nix/store/v8x8lf1rvvz6197009qrzrm5cjrls1xl-ckbcomp-1.187
/nix/store/v8x8lf1rvvz6197009qrzrm5cjrls1xl-ckbcomp-1.187/bin/ckbcomp: interpreter directive changed from "/usr/bin/perl" to "/nix/store/y1fhdnmisp4fhpjg6s9ij10ka24k1zww-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/v8x8lf1rvvz6197009qrzrm5cjrls1xl-ckbcomp-1.187...
/nix/store/v8x8lf1rvvz6197009qrzrm5cjrls1xl-ckbcomp-1.187
```

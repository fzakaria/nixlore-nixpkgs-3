From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nullidentdmod: Init at 1.3
Date: Tue, 04 Sep 2018 16:51:13 +0000
Message-ID: <46040.c418440136@nixpkgs.nixlore.dev>
In-Reply-To: <46040@nixpkgs.nixlore.dev>
References: <46040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46040#issuecomment-418440136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46040&attempt_id=7f579c45-e651-42bc-82d6-dcf68f948c22)

Attempted: nullidentdmod

Partial log (click to expand)
```
gcc -o nullidentdmod nullidentdmod.o -D_POSIX_SOURCE -std=c99 -Wall -Os
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jxq3mxsblixhh2jxia4y87cg6j10kdrw-nullidentdmod-1.3
shrinking /nix/store/jxq3mxsblixhh2jxia4y87cg6j10kdrw-nullidentdmod-1.3/bin/nullidentdmod
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jxq3mxsblixhh2jxia4y87cg6j10kdrw-nullidentdmod-1.3/bin
patching script interpreter paths in /nix/store/jxq3mxsblixhh2jxia4y87cg6j10kdrw-nullidentdmod-1.3
checking for references to /build in /nix/store/jxq3mxsblixhh2jxia4y87cg6j10kdrw-nullidentdmod-1.3...
/nix/store/jxq3mxsblixhh2jxia4y87cg6j10kdrw-nullidentdmod-1.3
```

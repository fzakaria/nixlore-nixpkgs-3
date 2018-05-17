From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.15 -> 1.2.16
Date: Thu, 17 May 2018 12:22:53 +0000
Message-ID: <40664.c389847675@nixpkgs.nixlore.dev>
In-Reply-To: <40664@nixpkgs.nixlore.dev>
References: <40664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40664#issuecomment-389847675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40664&attempt_id=52ce7134-b583-41a2-a13a-4cfb576feee3)

Attempted: librelp

Partial log (click to expand)
```
make[2]: Leaving directory '/build/librelp-1.2.16'
make[1]: Leaving directory '/build/librelp-1.2.16'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7avhgnmlbkhjfiq22q16688yl57fs2is-librelp-1.2.16
shrinking /nix/store/7avhgnmlbkhjfiq22q16688yl57fs2is-librelp-1.2.16/lib/librelp.so.0.4.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7avhgnmlbkhjfiq22q16688yl57fs2is-librelp-1.2.16/lib
patching script interpreter paths in /nix/store/7avhgnmlbkhjfiq22q16688yl57fs2is-librelp-1.2.16
checking for references to /build in /nix/store/7avhgnmlbkhjfiq22q16688yl57fs2is-librelp-1.2.16...
/nix/store/7avhgnmlbkhjfiq22q16688yl57fs2is-librelp-1.2.16
```

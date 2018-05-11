From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 3.0.1 -> 3.1.0
Date: Fri, 11 May 2018 19:08:57 +0000
Message-ID: <40344.c388458284@nixpkgs.nixlore.dev>
In-Reply-To: <40344@nixpkgs.nixlore.dev>
References: <40344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40344#issuecomment-388458284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40344&attempt_id=ac8548f9-2f5b-485b-9b11-484a9e63557e)

Attempted: openmpi

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-openmpi-3.1.0.drv-0/openmpi-3.1.0'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-openmpi-3.1.0.drv-0/openmpi-3.1.0'
make[1]: Leaving directory '/private/tmp/nix-build-openmpi-3.1.0.drv-0/openmpi-3.1.0'
post-installation fixup
gzipping man pages under /nix/store/cn50qj5gdb19zdpyk8p89xg1gyl7p2cw-openmpi-3.1.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cn50qj5gdb19zdpyk8p89xg1gyl7p2cw-openmpi-3.1.0/lib  /nix/store/cn50qj5gdb19zdpyk8p89xg1gyl7p2cw-openmpi-3.1.0/bin
patching script interpreter paths in /nix/store/cn50qj5gdb19zdpyk8p89xg1gyl7p2cw-openmpi-3.1.0
/nix/store/cn50qj5gdb19zdpyk8p89xg1gyl7p2cw-openmpi-3.1.0
```

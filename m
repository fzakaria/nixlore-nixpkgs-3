From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucl: patch shebang configure so full-featured 'bash' is used, fix
Date: Sun, 04 Feb 2018 16:44:53 +0000
Message-ID: <34592.c362920864@nixpkgs.nixlore.dev>
In-Reply-To: <34592@nixpkgs.nixlore.dev>
References: <34592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34592#issuecomment-362920864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34592&attempt_id=5a54d937-61f5-4fb1-ab58-678321effcc7)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/tmp/nix-build-ucl-1.03.drv-0/ucl-1.03'
make[1]: Leaving directory '/tmp/nix-build-ucl-1.03.drv-0/ucl-1.03'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/10w7x5drvgzvh3gw5852zfs98brrm6sy-ucl-1.03
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/10w7x5drvgzvh3gw5852zfs98brrm6sy-ucl-1.03/lib 
patching script interpreter paths in /nix/store/10w7x5drvgzvh3gw5852zfs98brrm6sy-ucl-1.03
checking for references to /tmp/nix-build-ucl-1.03.drv-0 in /nix/store/10w7x5drvgzvh3gw5852zfs98brrm6sy-ucl-1.03...
/nix/store/10w7x5drvgzvh3gw5852zfs98brrm6sy-ucl-1.03
```

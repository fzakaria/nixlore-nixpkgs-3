From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrbinutils: 2.30 -> 2.31
Date: Thu, 19 Jul 2018 00:27:52 +0000
Message-ID: <43787.c406115364@nixpkgs.nixlore.dev>
In-Reply-To: <43787@nixpkgs.nixlore.dev>
References: <43787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43787#issuecomment-406115364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43787&attempt_id=fcd59540-ef49-4e31-b57c-3e9f0197f33d)

Attempted: avrbinutils

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-avr-binutils-2.31.drv-0/binutils-2.31/libiberty/testsuite'
make[2]: Leaving directory '/private/tmp/nix-build-avr-binutils-2.31.drv-0/binutils-2.31/libiberty'
make[1]: Nothing to be done for 'install-target'.
make[1]: Leaving directory '/private/tmp/nix-build-avr-binutils-2.31.drv-0/binutils-2.31'
post-installation fixup
gzipping man pages under /nix/store/6kldif4cvnankhik97vgil577nhv4b2x-avr-binutils-2.31/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6kldif4cvnankhik97vgil577nhv4b2x-avr-binutils-2.31/bin
patching script interpreter paths in /nix/store/6kldif4cvnankhik97vgil577nhv4b2x-avr-binutils-2.31
/nix/store/6kldif4cvnankhik97vgil577nhv4b2x-avr-binutils-2.31
```

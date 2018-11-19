From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 3.1.3 -> 4.0.0
Date: Mon, 19 Nov 2018 06:09:13 +0000
Message-ID: <50675.c439781825@nixpkgs.nixlore.dev>
In-Reply-To: <50675@nixpkgs.nixlore.dev>
References: <50675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50675#issuecomment-439781825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50675&attempt_id=dd57494a-94e4-4793-aa25-37dc87445a5a)

Attempted: openmpi

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-openmpi-4.0.0.drv-0/openmpi-4.0.0'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-openmpi-4.0.0.drv-0/openmpi-4.0.0'
make[1]: Leaving directory '/private/tmp/nix-build-openmpi-4.0.0.drv-0/openmpi-4.0.0'
post-installation fixup
gzipping man pages under /nix/store/hjkwrb7jhyczsxl58mxix399faz3hh42-openmpi-4.0.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hjkwrb7jhyczsxl58mxix399faz3hh42-openmpi-4.0.0/lib  /nix/store/hjkwrb7jhyczsxl58mxix399faz3hh42-openmpi-4.0.0/bin
patching script interpreter paths in /nix/store/hjkwrb7jhyczsxl58mxix399faz3hh42-openmpi-4.0.0
/nix/store/hjkwrb7jhyczsxl58mxix399faz3hh42-openmpi-4.0.0
```

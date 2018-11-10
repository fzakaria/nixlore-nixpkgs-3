From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 3.1.2 -> 3.1.3
Date: Sat, 10 Nov 2018 13:00:17 +0000
Message-ID: <50164.c437582245@nixpkgs.nixlore.dev>
In-Reply-To: <50164@nixpkgs.nixlore.dev>
References: <50164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50164#issuecomment-437582245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50164&attempt_id=8a5bd52e-0e36-43d8-add1-70d6a6b66770)

Attempted: openmpi

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-openmpi-3.1.3.drv-0/openmpi-3.1.3'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-openmpi-3.1.3.drv-0/openmpi-3.1.3'
make[1]: Leaving directory '/private/tmp/nix-build-openmpi-3.1.3.drv-0/openmpi-3.1.3'
post-installation fixup
gzipping man pages under /nix/store/clmxj8w3kq9qggl16hhggdfqk4xi91da-openmpi-3.1.3/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/clmxj8w3kq9qggl16hhggdfqk4xi91da-openmpi-3.1.3/lib  /nix/store/clmxj8w3kq9qggl16hhggdfqk4xi91da-openmpi-3.1.3/bin
patching script interpreter paths in /nix/store/clmxj8w3kq9qggl16hhggdfqk4xi91da-openmpi-3.1.3
/nix/store/clmxj8w3kq9qggl16hhggdfqk4xi91da-openmpi-3.1.3
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: 3.0.0 -> 3.0.0.20180802
Date: Fri, 09 Nov 2018 15:19:41 +0000
Message-ID: <50029.c437391258@nixpkgs.nixlore.dev>
In-Reply-To: <50029@nixpkgs.nixlore.dev>
References: <50029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50029#issuecomment-437391258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50029&attempt_id=8892edee-ce01-4e92-9b63-d7c5835411ba)

Attempted: newlib

Partial log (click to expand)
```
/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash ./mkinstalldirs /nix/store/h1h7ih4swx42bdmzxw7qg9gqr58qhnww-newlib-3.0.0.20180802 /nix/store/h1h7ih4swx42bdmzxw7qg9gqr58qhnww-newlib-3.0.0.20180802
make[2]: Entering directory '/private/tmp/nix-build-newlib-3.0.0.20180802.drv-0/newlib-3.0.0.20180802/etc'
make[2]: Nothing to be done for 'install'.
make[2]: Leaving directory '/private/tmp/nix-build-newlib-3.0.0.20180802.drv-0/newlib-3.0.0.20180802/etc'
make[1]: Nothing to be done for 'install-target'.
make[1]: Leaving directory '/private/tmp/nix-build-newlib-3.0.0.20180802.drv-0/newlib-3.0.0.20180802'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/h1h7ih4swx42bdmzxw7qg9gqr58qhnww-newlib-3.0.0.20180802
/nix/store/h1h7ih4swx42bdmzxw7qg9gqr58qhnww-newlib-3.0.0.20180802
```

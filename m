From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 4.2.2 -> 4.4.1
Date: Wed, 26 Sep 2018 14:29:03 +0000
Message-ID: <47391.c424736770@nixpkgs.nixlore.dev>
In-Reply-To: <47391@nixpkgs.nixlore.dev>
References: <47391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47391#issuecomment-424736770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47391&attempt_id=de0468eb-62fe-4f06-b58b-6110e33b5ecf)

Attempted: octave

Partial log (click to expand)
```
checking whether SDOT is called correctly from Fortran... yes
checking whether DDOT is called correctly from Fortran... yes
checking whether CDOTU is called correctly from Fortran... yes
checking whether ZDOTU is called correctly from Fortran... yes
checking BLAS library integer size... 4
checking for cheev_ in -lopenblas... yes
checking default size of Fortran INTEGER... 8
configure: error: your Fortran compiler must have an option for setting the default integer size to be the same size as your BLAS library uses (4 bytes).  See the file INSTALL for more information.
builder for '/nix/store/50ff0swi3x77fld8ggsyyha1p571i1ys-octave-4.4.1.drv' failed with exit code 1
error: build of '/nix/store/50ff0swi3x77fld8ggsyyha1p571i1ys-octave-4.4.1.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20181001_b -> 20181101_a
Date: Wed, 07 Nov 2018 09:05:12 +0000
Message-ID: <49834.c436553601@nixpkgs.nixlore.dev>
In-Reply-To: <49834@nixpkgs.nixlore.dev>
References: <49834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49834#issuecomment-436553601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49834&attempt_id=968b9e02-004f-4e9a-8843-71d2580c174b)

Attempted: gildas

Partial log (click to expand)
```
   w2d(:,:) = .false.

Warning: 'w2d.dim[1].ubound' may be used uninitialized in this function [-Wmaybe-uninitialized]
built/x86_64-darwin-gfortran-openmp/setup.f90:999:0:

   logical, allocatable :: m2d(:,:)

Warning: 'm2d.offset' may be used uninitialized in this function [-Wmaybe-uninitialized]
building of '/nix/store/811hfwvcvg9vvpp8g1ka595a5ibz770s-gildas-20181101_a.drv' timed out after 1800 seconds
error: build of '/nix/store/811hfwvcvg9vvpp8g1ka595a5ibz770s-gildas-20181101_a.drv' failed
```

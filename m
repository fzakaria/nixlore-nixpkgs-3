From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas, numpy: fix w/musl
Date: Thu, 15 Mar 2018 23:56:08 +0000
Message-ID: <37047.c373559623@nixpkgs.nixlore.dev>
In-Reply-To: <37047@nixpkgs.nixlore.dev>
References: <37047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37047#issuecomment-373559623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37047&attempt_id=3f5039fd-9878-45c2-97fe-cdbf011dfb09)

Attempted: openblas

Partial log (click to expand)
```
these paths will be fetched (5.19 MiB download, 44.12 MiB unpacked):
  /nix/store/8psxnx4jdpr052mhzfw2f0fy749va2gs-gfortran-7.3.0-lib
  /nix/store/mksjkzkxj7g7qws782dhlwb6zxyma5ks-openblas-0.2.20
copying path '/nix/store/8psxnx4jdpr052mhzfw2f0fy749va2gs-gfortran-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/mksjkzkxj7g7qws782dhlwb6zxyma5ks-openblas-0.2.20' from 'https://cache.nixos.org'...
/nix/store/mksjkzkxj7g7qws782dhlwb6zxyma5ks-openblas-0.2.20
```

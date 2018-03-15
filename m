From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas, numpy: fix w/musl
Date: Thu, 15 Mar 2018 23:55:41 +0000
Message-ID: <37047.c373559551@nixpkgs.nixlore.dev>
In-Reply-To: <37047@nixpkgs.nixlore.dev>
References: <37047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37047#issuecomment-373559551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37047&attempt_id=d1212722-61cb-41de-babd-9b0d01286a5e)

Attempted: openblas

Partial log (click to expand)
```
these paths will be fetched (3.06 MiB download, 16.11 MiB unpacked):
  /nix/store/p3b3wj8wlhpswchzkzahk7sp5fjh63pi-gfortran-7.3.0-lib
  /nix/store/qzjz6hjgw24ad0p2apiirn8kib5zg498-openblas-0.2.20
copying path '/nix/store/p3b3wj8wlhpswchzkzahk7sp5fjh63pi-gfortran-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/qzjz6hjgw24ad0p2apiirn8kib5zg498-openblas-0.2.20' from 'https://cache.nixos.org'...
/nix/store/qzjz6hjgw24ad0p2apiirn8kib5zg498-openblas-0.2.20
```

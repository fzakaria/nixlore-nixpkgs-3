From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas, numpy: fix w/musl
Date: Thu, 15 Mar 2018 23:55:35 +0000
Message-ID: <37047.c373559528@nixpkgs.nixlore.dev>
In-Reply-To: <37047@nixpkgs.nixlore.dev>
References: <37047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37047#issuecomment-373559528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37047&attempt_id=6706a1aa-12cd-449e-91b0-e29bec7d3756)

Attempted: openblas

Partial log (click to expand)
```
these paths will be fetched (5.86 MiB download, 86.99 MiB unpacked):
  /nix/store/7x23jksd0lnxah2rhnf56xlfysdyl15r-openblas-0.2.20
  /nix/store/jar95aljq4zcwxkxq981yv0bpk9ii1px-gfortran-7.3.0-lib
copying path '/nix/store/jar95aljq4zcwxkxq981yv0bpk9ii1px-gfortran-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/7x23jksd0lnxah2rhnf56xlfysdyl15r-openblas-0.2.20' from 'https://cache.nixos.org'...
/nix/store/7x23jksd0lnxah2rhnf56xlfysdyl15r-openblas-0.2.20
```

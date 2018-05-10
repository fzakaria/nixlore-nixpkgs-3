From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Simplify float handling
Date: Thu, 10 May 2018 22:27:10 +0000
Message-ID: <40306.c388204791@nixpkgs.nixlore.dev>
In-Reply-To: <40306@nixpkgs.nixlore.dev>
References: <40306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40306#issuecomment-388204791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40306&attempt_id=719bae52-68f7-4795-bf2d-56a772a6d79c)

Attempted: gcc

The following builds were skipped because they don't evaluate on x86_64-darwin: glibc

Partial log (click to expand)
```
assertion failed at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/development/libraries/glibc/default.nix[0m:8:1

these paths will be fetched (37.20 MiB download, 155.10 MiB unpacked):
  /nix/store/7j56b0vlaw1klmvscjz7sgkaplah7dyn-gcc-wrapper-7.3.0
  /nix/store/g73xs45jy9cpqj326gkw6xh9chqfdp8x-gcc-7.3.0-lib
  /nix/store/hx3siphz67qji0ag17hnnblywi3136z2-gcc-7.3.0
copying path '/nix/store/g73xs45jy9cpqj326gkw6xh9chqfdp8x-gcc-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/hx3siphz67qji0ag17hnnblywi3136z2-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7j56b0vlaw1klmvscjz7sgkaplah7dyn-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/7j56b0vlaw1klmvscjz7sgkaplah7dyn-gcc-wrapper-7.3.0
```

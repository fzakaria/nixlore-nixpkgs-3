From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numix-icon-theme-square: 18-02-16 -> 18.08.17
Date: Mon, 20 Aug 2018 15:19:31 +0000
Message-ID: <45390.c414355122@nixpkgs.nixlore.dev>
In-Reply-To: <45390@nixpkgs.nixlore.dev>
References: <45390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45390#issuecomment-414355122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45390&attempt_id=d5ff2355-75b6-48cf-bcbf-dbe4cdfbab73)

Attempted: numix-icon-theme-square

Partial log (click to expand)
```
                                 Dload  Upload   Total   Spent    Left  Speed
100   146    0   146    0     0    768      0 --:--:-- --:--:-- --:--:--   768
100 1916k  100 1916k    0     0  2971k      0 --:--:-- --:--:-- --:--:-- 7370k
unpacking source archive /private/tmp/nix-build-source.drv-0/18.08.17.tar.gz
fixed-output derivation produced path '/nix/store/zq5fid3dyglhb486rm8cymfhcbbqfcmw-source' with sha256 hash '1cnzq0z318vjrw5knf78n5yj73hrs62a6awcdh91ys2wmx675l9q' instead of the expected hash '0pn5m73zd240bk2kilcgv57xn7grhbcj5ay4w1jzzn1f4ifaa0w8'
copying path '/nix/store/gpiizkvrqsdy9w9dd27xm5h5yjf9rf89-at-spi2-core-2.28.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vinz2ng123aqrwrqw75xwgv1n79p0lai-at-spi2-atk-2.26.2' from 'https://cache.nixos.org'...
copying path '/nix/store/cmz0mlf1k6p0jbhbakcmcvy1h4bylglz-gtk+3-3.22.30-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/mdv9l8czl3fd01ibrmcpmiz0ixfzcp5h-numix-icon-theme-square-18.08.17.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mdv9l8czl3fd01ibrmcpmiz0ixfzcp5h-numix-icon-theme-square-18.08.17.drv' failed
```

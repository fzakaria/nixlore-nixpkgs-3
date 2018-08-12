From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: linux: inherit texinfo in stage4 instead of the final stdenv
Date: Sun, 12 Aug 2018 12:06:53 +0000
Message-ID: <44932.c412338441@nixpkgs.nixlore.dev>
In-Reply-To: <44932@nixpkgs.nixlore.dev>
References: <44932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44932#issuecomment-412338441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44932&attempt_id=2dfe95f8-4491-4bac-9d77-9c332f5be2de)

Attempted: stdenv

Partial log (click to expand)
```
make[1]: Leaving directory '/build/patch-2.7.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ar4gqx28mmzjbb3nzyyj20nqfg2vqi2c-patch-2.7.6
shrinking /nix/store/ar4gqx28mmzjbb3nzyyj20nqfg2vqi2c-patch-2.7.6/bin/patch
gzipping man pages under /nix/store/ar4gqx28mmzjbb3nzyyj20nqfg2vqi2c-patch-2.7.6/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/ar4gqx28mmzjbb3nzyyj20nqfg2vqi2c-patch-2.7.6/bin
checking for references to /build in /nix/store/ar4gqx28mmzjbb3nzyyj20nqfg2vqi2c-patch-2.7.6...
building '/nix/store/k0ljgqdl13ckd8anvbap3dbbf24xbqi5-stdenv-linux.drv'...
/nix/store/zg4xp1gl2sqs360zksvvmcwrldyqhjig-stdenv-linux
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 0.16 -> 1.0.3
Date: Wed, 28 Feb 2018 03:45:26 +0000
Message-ID: <35992.c369112074@nixpkgs.nixlore.dev>
In-Reply-To: <35992@nixpkgs.nixlore.dev>
References: <35992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35992#issuecomment-369112074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35992&attempt_id=eb5815eb-fd25-4538-962c-d6fc4637d266)

Partial log (click to expand)
```
  /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c re2c '/nix/store/5g9apxa2kgspm123g9a9qdr6ql02vh3i-re2c-1.0.3/bin'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/5g9apxa2kgspm123g9a9qdr6ql02vh3i-re2c-1.0.3/share/man/man1'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 doc/re2c.1 '/nix/store/5g9apxa2kgspm123g9a9qdr6ql02vh3i-re2c-1.0.3/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-re2c-1.0.3.drv-0/source/re2c'
post-installation fixup
gzipping man pages under /nix/store/5g9apxa2kgspm123g9a9qdr6ql02vh3i-re2c-1.0.3/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5g9apxa2kgspm123g9a9qdr6ql02vh3i-re2c-1.0.3/bin
patching script interpreter paths in /nix/store/5g9apxa2kgspm123g9a9qdr6ql02vh3i-re2c-1.0.3
/nix/store/5g9apxa2kgspm123g9a9qdr6ql02vh3i-re2c-1.0.3
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 1.0.3 -> 1.1
Date: Thu, 30 Aug 2018 18:12:43 +0000
Message-ID: <45800.c417416161@nixpkgs.nixlore.dev>
In-Reply-To: <45800@nixpkgs.nixlore.dev>
References: <45800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45800#issuecomment-417416161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45800&attempt_id=e4dce7f8-c623-4da1-b4a7-607f58b87848)

Attempted: re2c

Partial log (click to expand)
```
  /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c re2c '/nix/store/hpawywrd83b6c0k0978xrlbr3mj8axmg-re2c-1.1/bin'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/hpawywrd83b6c0k0978xrlbr3mj8axmg-re2c-1.1/share/man/man1'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 doc/re2c.1 '/nix/store/hpawywrd83b6c0k0978xrlbr3mj8axmg-re2c-1.1/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-re2c-1.1.drv-0/source/re2c'
post-installation fixup
gzipping man pages under /nix/store/hpawywrd83b6c0k0978xrlbr3mj8axmg-re2c-1.1/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hpawywrd83b6c0k0978xrlbr3mj8axmg-re2c-1.1/bin
patching script interpreter paths in /nix/store/hpawywrd83b6c0k0978xrlbr3mj8axmg-re2c-1.1
/nix/store/hpawywrd83b6c0k0978xrlbr3mj8axmg-re2c-1.1
```

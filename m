From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] libgcrypt: 1.8.2 -> 1.8.3
Date: Thu, 14 Jun 2018 22:12:16 +0000
Message-ID: <42046.c397454252@nixpkgs.nixlore.dev>
In-Reply-To: <42046@nixpkgs.nixlore.dev>
References: <42046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42046#issuecomment-397454252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42046&attempt_id=f6ae820a-289a-4c7f-8e13-f9bf6dfe60a7)

Attempted: libgcrypt

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libgcrypt-1.8.3.drv-0/libgcrypt-1.8.3/doc'
make[2]: Nothing to be done for 'check-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libgcrypt-1.8.3.drv-0/libgcrypt-1.8.3/doc'
make[1]: Leaving directory '/private/tmp/nix-build-libgcrypt-1.8.3.drv-0/libgcrypt-1.8.3/doc'
Making check in tests
make[1]: Entering directory '/private/tmp/nix-build-libgcrypt-1.8.3.drv-0/libgcrypt-1.8.3/tests'
make  check-TESTS
make[2]: Entering directory '/private/tmp/nix-build-libgcrypt-1.8.3.drv-0/libgcrypt-1.8.3/tests'
building of '/nix/store/xlkf003n9bnx7vvsmla585dlkl901kap-libgcrypt-1.8.3.drv' timed out after 1800 seconds
error: build of '/nix/store/xlkf003n9bnx7vvsmla585dlkl901kap-libgcrypt-1.8.3.drv' failed
```

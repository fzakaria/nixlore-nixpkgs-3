From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpfm: 4.9.0 -> 4.10.0
Date: Thu, 14 Jun 2018 12:19:49 +0000
Message-ID: <42004.c397274052@nixpkgs.nixlore.dev>
In-Reply-To: <42004@nixpkgs.nixlore.dev>
References: <42004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42004#issuecomment-397274052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42004&attempt_id=cd96d0ac-f74c-455d-8339-760c0c54c66a)

Attempted: libpfm

Partial log (click to expand)
```
mkdir -p /nix/store/wzy9wivn3rdk3rhid7pzfn6c80k5f9hh-libpfm-4.10.0/lib
install -m 644 libpfm.a /nix/store/wzy9wivn3rdk3rhid7pzfn6c80k5f9hh-libpfm-4.10.0/lib
install  /nix/store/wzy9wivn3rdk3rhid7pzfn6c80k5f9hh-libpfm-4.10.0/lib
install: missing destination file operand after '/nix/store/wzy9wivn3rdk3rhid7pzfn6c80k5f9hh-libpfm-4.10.0/lib'
Try 'install --help' for more information.
make[1]: *** [Makefile:397: install] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libpfm-4.10.0.drv-0/libpfm-4.10.0/lib'
make: *** [Makefile:70: install] Error 2
builder for '/nix/store/nb18gn1agd7a1507mscbhlbl6ifnzal3-libpfm-4.10.0.drv' failed with exit code 2
error: build of '/nix/store/nb18gn1agd7a1507mscbhlbl6ifnzal3-libpfm-4.10.0.drv' failed
```

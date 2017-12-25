From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc prebuilt: Add 7.8.4, 7.10.3 and 8.2.1, and make consistent style
Date: Mon, 25 Dec 2017 17:30:47 +0000
Message-ID: <33054.r85493600@nixpkgs.nixlore.dev>
In-Reply-To: <33054@nixpkgs.nixlore.dev>
References: <33054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33054#pullrequestreview-85493600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
configuring
configure flags: --prefix=/nix/store/qahjdkld6nfkw2zg48ali5fwrqqgmhix-ghc-7.8.4-binary --with-gmp-libraries=/nix/store/7r5mrc8m2kfm2dl1ryv1l5pjqlsqprm7-gmp-6.1.2/lib --with-gmp-includes=/nix/store/az6h3pli4452vfhqvd5chbgn1sf67vkc-gmp-6.1.2-dev/include --with-gcc=/nix/store/5risb4vz1y9agqc2z37f87jpcmvvc26n-gcc-clang-wrapper.sh
checking for path to top of build tree... dyld: Library not loaded: /usr/lib/libiconv.2.dylib
  Referenced from: /private/tmp/nix-build-ghc-7.8.4-binary.drv-0/ghc-7.8.4/utils/ghc-pwd/dist-install/build/tmp/ghc-pwd
  Reason: no suitable image found.  Did find:
	/usr/lib/libiconv.2.dylib: file system sandbox blocked stat()
	/usr/lib/libiconv.2.dylib: file system sandbox blocked stat()
configure: error: cannot determine current directory
builder for '/nix/store/0s5ccr3hfqpq63b6j3pdq8k1h6cyi8n9-ghc-7.8.4-binary.drv' failed with exit code 1
error: build of '/nix/store/0s5ccr3hfqpq63b6j3pdq8k1h6cyi8n9-ghc-7.8.4-binary.drv', '/nix/store/dawpwwqh6m3gz3cgyj3dshd6km4fc2ys-ghc-8.2.1-binary.drv', '/nix/store/ds3snrhfnnwc4w9bz99s9wdsncl9j3s6-ghc-7.10.3-binary.drv' failed
```

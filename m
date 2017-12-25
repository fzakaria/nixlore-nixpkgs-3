From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc prebuilt: Add 7.8.4, 7.10.3 and 8.2.1, and make consistent style
Date: Mon, 25 Dec 2017 22:16:17 +0000
Message-ID: <33054.r85497051@nixpkgs.nixlore.dev>
In-Reply-To: <33054@nixpkgs.nixlore.dev>
References: <33054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33054#pullrequestreview-85497051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
/nix/store/z3k8y3x9hdz1m2a3c002z21qi7hlly5v-ghc-7.10.3-binary/lib/ghc-7.10.3/ghc_0AG9TOjDEtx4Ji3wSwHOBe
"/nix/store/z3k8y3x9hdz1m2a3c002z21qi7hlly5v-ghc-7.10.3-binary/lib/ghc-7.10.3/bin/ghc-pkg" --force --global-package-db "/nix/store/z3k8y3x9hdz1m2a3c002z21qi7hlly5v-ghc-7.10.3-binary/lib/ghc-7.10.3/package.conf.d" update rts/dist/package.conf.install
dyld: Library not loaded: @executable_path/libiconv.dylib
  Referenced from: /nix/store/z3k8y3x9hdz1m2a3c002z21qi7hlly5v-ghc-7.10.3-binary/lib/ghc-7.10.3/bin/ghc-pkg
  Reason: no suitable image found.  Did find:
	/usr/lib/libiconv.dylib: file system sandbox blocked stat()
make[1]: *** [ghc.mk:925: install_packages] Abort trap: 6
make: *** [Makefile:24: install] Error 2
builder for '/nix/store/w3bhvacl5yc4srhids8z4ipji6rdnz52-ghc-7.10.3-binary.drv' failed with exit code 2
error: build of '/nix/store/3bq3qykc8m5h4z3qyd1w5q4akappqal8-ghc-7.8.4-binary.drv', '/nix/store/3s5s5bapwic00qjm9z373bvv42b9rgwz-ghc-8.2.1-binary.drv', '/nix/store/w3bhvacl5yc4srhids8z4ipji6rdnz52-ghc-7.10.3-binary.drv' failed
```

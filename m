From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octopus: init at 7.2
Date: Sun, 21 Jan 2018 03:11:44 +0000
Message-ID: <34094.r90320562@nixpkgs.nixlore.dev>
In-Reply-To: <34094@nixpkgs.nixlore.dev>
References: <34094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34094#pullrequestreview-90320562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
make[3]: *** [Makefile:751: test-suite.log] Error 1
make[3]: Leaving directory '/build/gsl-2.4/linalg'
make[2]: *** [Makefile:859: check-TESTS] Error 2
make[2]: Leaving directory '/build/gsl-2.4/linalg'
make[1]: *** [Makefile:930: check-am] Error 2
make[1]: Leaving directory '/build/gsl-2.4/linalg'
make: *** [Makefile:961: check-recursive] Error 1
builder for '/nix/store/25adkpa9ma0fsyy5rx6nh0vkcdhv7az8-gsl-2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/cxp46v6c9xarfd3mbg4c8v8jqfp64cgb-octopus-7.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cxp46v6c9xarfd3mbg4c8v8jqfp64cgb-octopus-7.2.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.7p1 -> 7.9p1
Date: Mon, 22 Oct 2018 09:53:51 +0000
Message-ID: <48784.c431790368@nixpkgs.nixlore.dev>
In-Reply-To: <48784@nixpkgs.nixlore.dev>
References: <48784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48784#issuecomment-431790368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48784&attempt_id=c291c86d-f884-40b9-8e30-5c247d650b4b)

Attempted: openssh_hpn, openssh_gssapi

Partial log (click to expand)
```
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv' failed with exit code 254
cannot build derivation '/nix/store/mbr1lzg0m0vfrvmmg4bcaml5gzgqgixi-hpn-KitchenSink-7_8_P1.tar.gz.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5yhqvcs98jw8v1gi18w1wankybcvisn4-openssh-7.9p1.tar.gz.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jni36d02bp2hk2g0jniwqkchz2kfrj0d-openssh-gssapi.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iw8w1115x8szm8cvp2qsm7w3jbs6986b-openssh-7.8p1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x41rlcvgh4j9gxkg5c50am4m5a4znsxh-openssh-7.9p1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/iw8w1115x8szm8cvp2qsm7w3jbs6986b-openssh-7.8p1.drv', '/nix/store/x41rlcvgh4j9gxkg5c50am4m5a4znsxh-openssh-7.9p1.drv' failed
```

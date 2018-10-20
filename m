From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-icon-theme: 4.3.1 -> 5.0
Date: Sat, 20 Oct 2018 23:16:29 +0000
Message-ID: <48761.c431625346@nixpkgs.nixlore.dev>
In-Reply-To: <48761@nixpkgs.nixlore.dev>
References: <48761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48761#issuecomment-431625346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48761&attempt_id=8943546f-0062-4caf-a405-a55903f87a6e)

Attempted: elementary-icon-theme

Partial log (click to expand)
```
copying path '/nix/store/akbdmpq47vrr1qmsfdihw8n724k3497j-at-spi2-core-2.28.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nkbdv8q7sfs71jw0xgp2adamf1477cj9-at-spi2-atk-2.26.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1clzm20x712rfdmhxrgkzhjq3fgirwnw-gtk+3-3.22.30-dev' from 'https://cache.nixos.org'...
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv' failed with exit code 254
cannot build derivation '/nix/store/lraj44icnai47p98kl04a24s8b39sdzg-source.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dlzch0lz4b2gysbzybsa7fmv43qwa39j-elementary-icon-theme-5.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dlzch0lz4b2gysbzybsa7fmv43qwa39j-elementary-icon-theme-5.0.drv' failed
```

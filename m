From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctools, apple libiconv: Apple clean up for iOS cross
Date: Wed, 02 May 2018 03:43:57 +0000
Message-ID: <39844.c385856503@nixpkgs.nixlore.dev>
In-Reply-To: <39844@nixpkgs.nixlore.dev>
References: <39844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39844#issuecomment-385856503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39844&attempt_id=c51f1373-4300-4175-8d7d-49afc38da137)

Attempted: darwin.libiconv

Partial log (click to expand)
```
cannot build derivation '/nix/store/jjhdc535xy0mx59rhlqwn7728ak2ggs0-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/yjnw1fzi3hwc242vmfli0brac7kwnjvc-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/c44ivqmfbi6cwv3akczkfswq93hdyk2v-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ad6aagi1bi2rnqkgmvismhsch4bjgg64-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/03n5b76lasw6v72c1jadxcykyjajhd8x-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/zq3fzbyqqjhgavsfwvj2p99dnigp1wva-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/zqz0hhg951lg73qj8dvj3p7j53953jh3-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/zyb6fn5560psjglc4ng7swnxrhh1pbjf-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/wva96y7sdzckf67zr73l4cjv0i3chdim-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
error: build of '/nix/store/wva96y7sdzckf67zr73l4cjv0i3chdim-libiconv-osx-10.11.6.drv' failed
```

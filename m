From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] Python: last major updates package set
Date: Mon, 26 Feb 2018 19:19:29 +0000
Message-ID: <35680.c368616956@nixpkgs.nixlore.dev>
In-Reply-To: <35680@nixpkgs.nixlore.dev>
References: <35680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35680#issuecomment-368616956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35680&attempt_id=46f8496f-a25c-4aba-afbd-010d438b1e2a)

Partial log (click to expand)
```
cannot build derivation '/nix/store/rd8w1qw9byiz1acds9gagw5g4k2f97nh-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3mm3a8gbmzk24yybckr0pa8dkpdd50h5-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jkd18lsbhfy8g9k132lzvw9d8ck592zv-CF-osx-10.10.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/9k6kiycbz4xr4iv8kn64p2z27swfmsqm-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/z60hsahvb04cdqc094lfkdz3hf00xh1k-python-2.7.14.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/icj019a3fbs0zj79ygfj3475h7l51lj7-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/fyaw1wav3b796vf4b6f9ykvy9cj97jfr-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pxln352321jdm4s8fzdwk39j3vdjb9yg-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/laavyi64xik5vbr6w1wsb2i8hiivqhpy-python-2.7.14.drv': 15 dependencies couldn't be built
error: build of '/nix/store/laavyi64xik5vbr6w1wsb2i8hiivqhpy-python-2.7.14.drv' failed
```

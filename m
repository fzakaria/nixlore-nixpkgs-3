From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.9 -> 1.1.10
Date: Sun, 01 Apr 2018 04:48:12 +0000
Message-ID: <37185.c377746275@nixpkgs.nixlore.dev>
In-Reply-To: <37185@nixpkgs.nixlore.dev>
References: <37185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37185#issuecomment-377746275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37185&attempt_id=b117da75-9320-45ad-b2a4-08d1ad859935)

Attempted: fluidsynth

Partial log (click to expand)
```
cannot build derivation '/nix/store/q9js7rk2yjryp08ni17h9xgskzljycnw-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/sdff5fzlz42nfikacia21xziqk1mifb3-libuv-1.19.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/n35gwc3wrdhxh3whk5cmvggm9rk9vcsx-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/grvi8pypvgba2b0silx6nlv5m0lddnl3-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/98lnkfrm8gsvj2cr279rijf0ai8l9y05-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/hwawz73irpvncz0zfclrcpfkm6ng1npc-apple-framework-AudioUnit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/w43w5rb7jssjkb8h7ibns24q0dlgwsxs-apple-framework-AudioToolbox.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/3mgfc3rm1z1lgi5fbyh5mfdmzx7h28i7-libsndfile-1.0.28.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/hdpacja7wv4s2acw8qiymysnpp2vkb4n-fluidsynth-1.1.10.drv': 11 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hdpacja7wv4s2acw8qiymysnpp2vkb4n-fluidsynth-1.1.10.drv' failed
```

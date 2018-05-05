From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: 2.7.14 -> 2.7.15 (bugfix + security)
Date: Sat, 05 May 2018 13:09:06 +0000
Message-ID: <40005.c386804597@nixpkgs.nixlore.dev>
In-Reply-To: <40005@nixpkgs.nixlore.dev>
References: <40005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40005#issuecomment-386804597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40005&attempt_id=53f57e99-4f64-458a-8263-f11875a9cd29)

Attempted: python

Partial log (click to expand)
```
cannot build derivation '/nix/store/9mbwbrvcqwmi69icq0pmxxl6ca0n1h7i-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/kf6hkdiwawp8qsdcaiixv7skxkgnflkh-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/mkbwkvkd0q05g2w41jyj3zccj5gb6awy-CF-osx-10.10.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/mf6livdkx5gmb62qhr5ckvmaggxk9ky7-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/431rja6phca9kxlxd8d1ikn124qlqpir-python-2.7.15.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/7qfpd74fdh714zyrn7g700jamxadqrsk-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/jrn8vnhx64c4zwr9fnljgbyi920s6gfd-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xcxl62hz5kb81rkd0ph7918255cydvwq-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/yjm6r3b66nkj4ki1r1vqm75kka4nbgf4-python-2.7.15.drv': 16 dependencies couldn't be built
error: build of '/nix/store/yjm6r3b66nkj4ki1r1vqm75kka4nbgf4-python-2.7.15.drv' failed
```

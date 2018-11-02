From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drop old ghc versions 7.10.3, 8.0.2, and 8.4.3.
Date: Fri, 02 Nov 2018 21:14:49 +0000
Message-ID: <49653.c435511205@nixpkgs.nixlore.dev>
In-Reply-To: <49653@nixpkgs.nixlore.dev>
References: <49653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49653#issuecomment-435511205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49653&attempt_id=3e4b40ae-cb6c-4835-b8fc-234cbdb2c3c1)

Attempted: zsh-git-prompt

Partial log (click to expand)
```
cannot build derivation '/nix/store/s0ljskp9nw3l4b2il6gjm8blhdskr11w-hscolour-1.24.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ab9c3j25syq0g551m6cjhi39w83qh5xy-nanospec-0.2.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7mh0y4x0x0z1bl18wzjvkz2xg6zdcs37-primitive-0.6.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fvy41km16rccy44rl39280z0jp2zxrnc-random-1.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0bqpk2280y7czaxwql14zaplqxri10pw-call-stack-0.1.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ain8612klyii3zpppbnksmmanmwbb8vm-tf-random-0.5.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0v2qnm9cf5ayhj0f42n8l7slz0bvd0il-HUnit-1.6.0.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1l338sfr0iabmra6wkmmx78ys42n6xx9-QuickCheck-2.11.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4sazwiapc3yg9cjsd55sv8y5sbxk1hdb-zsh-git-prompt-0.5.drv': 3 dependencies couldn't be built
error: build of '/nix/store/4sazwiapc3yg9cjsd55sv8y5sbxk1hdb-zsh-git-prompt-0.5.drv' failed
```

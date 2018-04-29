From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler: 1.14.6 -> 1.16.1
Date: Sun, 29 Apr 2018 18:37:32 +0000
Message-ID: <39597.c385271795@nixpkgs.nixlore.dev>
In-Reply-To: <39597@nixpkgs.nixlore.dev>
References: <39597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39597#issuecomment-385271795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39597&attempt_id=721422c7-4eee-403f-ab89-c6cdd54ad210)

Attempted: bundler, vagrant

Partial log (click to expand)
```
Result: FAIL
make[1]: *** [Makefile:47: prove] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-git-2.17.0.drv-0/git-2.17.0/t'
make: *** [Makefile:2484: test] Error 2
builder for '/nix/store/jrnb0kbaw9n4jk52wm15ym3nz73901sd-git-2.17.0.drv' failed with exit code 2
cannot build derivation '/nix/store/bggik7p5xndphn2hy6c7l6gsy7a9s2d5-vagrant-6a6805f.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rdwc8abwz01ndg2b1qy5qdmn0inmm7hh-ruby2.4.4-vagrant-2.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h556gg5h45qcw35yd3cvc9wfjnmvdww1-vagrant-2.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mkz3ws6szkg2m7854kg7hbx5vkr0wvms-vagrant-2.0.4.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/mkz3ws6szkg2m7854kg7hbx5vkr0wvms-vagrant-2.0.4.drv' failed
```

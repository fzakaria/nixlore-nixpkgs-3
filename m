From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler: 1.14.6 -> 1.16.1
Date: Fri, 27 Apr 2018 10:48:39 +0000
Message-ID: <39597.c384935698@nixpkgs.nixlore.dev>
In-Reply-To: <39597@nixpkgs.nixlore.dev>
References: <39597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39597#issuecomment-384935698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39597&attempt_id=97890aa8-bb4c-49e2-8a34-4981fab6e524)

Attempted: bundler, vagrant

Partial log (click to expand)
```
Files=801, Tests=18576, 415 wallclock secs ( 6.45 usr  2.99 sys + 1039.26 cusr 1476.02 csys = 2524.72 CPU)
Result: FAIL
make[1]: *** [Makefile:47: prove] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-git-2.17.0.drv-1/git-2.17.0/t'
make: *** [Makefile:2484: test] Error 2
builder for '/nix/store/w1dvhqdzx87xiq3h56pvazcaxrdsryac-git-2.17.0.drv' failed with exit code 2
cannot build derivation '/nix/store/mdi19fjhgx0qi2ln5pi9cfzrdpjn1ad8-ruby2.4.4-vagrant-2.0.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gsc2zv523mbybk7jkhdq8b6zcklwkydp-vagrant-2.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/62jvgzddi2qy3qawc0r2l4mf4mcfy5qs-vagrant-2.0.4.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/62jvgzddi2qy3qawc0r2l4mf4mcfy5qs-vagrant-2.0.4.drv' failed
```

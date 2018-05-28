From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Boogie: update to 2018-05-28
Date: Mon, 28 May 2018 20:10:02 +0000
Message-ID: <41169.c392596346@nixpkgs.nixlore.dev>
In-Reply-To: <41169@nixpkgs.nixlore.dev>
References: <41169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41169#issuecomment-392596346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41169&attempt_id=87df83d8-6daf-4fdf-a5dc-ed8f8df9023c)

Attempted: boogie

Partial log (click to expand)
```
make[1]: *** [Makefile:374: all-recursive] Error 1
make[1]: Leaving directory '/build/libgdiplus-2.10.9'
make: *** [Makefile:279: all] Error 2
builder for '/nix/store/wzf9bkwxpjapah449vdidix247p7nk5h-libgdiplus-2.10.9.drv' failed with exit code 2
cannot build derivation '/nix/store/k0qqm5bvmb6m72lrviv1kmcwn3pdjl6j-mono-5.8.0.108.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/87l2nbh6d4frz2cb68kvixylzkgnh6kh-dotnetbuildhelpers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w2845c7yf7vcd47r9m1siqn5zz0x39d0-NUnit-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ppk6cv7fzza4zkzyvzd3czq8rmsaxbn5-NUnit.Runners-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vbc2zn9w3kjc0nb71ir52g463s938b4d-Boogie-unstable-2018-05-28.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vbc2zn9w3kjc0nb71ir52g463s938b4d-Boogie-unstable-2018-05-28.drv' failed
```

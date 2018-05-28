From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boogie: enable usage as a vim plugin
Date: Mon, 28 May 2018 19:58:25 +0000
Message-ID: <40612.c392594831@nixpkgs.nixlore.dev>
In-Reply-To: <40612@nixpkgs.nixlore.dev>
References: <40612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40612#issuecomment-392594831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40612&attempt_id=2b630f7d-7df1-4dc2-98d4-3baf41aa2737)

Attempted: boogie

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libgdiplus-2.10.9/src'
make[1]: *** [Makefile:374: all-recursive] Error 1
make[1]: Leaving directory '/build/libgdiplus-2.10.9'
make: *** [Makefile:279: all] Error 2
builder for '/nix/store/wzf9bkwxpjapah449vdidix247p7nk5h-libgdiplus-2.10.9.drv' failed with exit code 2
cannot build derivation '/nix/store/k0qqm5bvmb6m72lrviv1kmcwn3pdjl6j-mono-5.8.0.108.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/87l2nbh6d4frz2cb68kvixylzkgnh6kh-dotnetbuildhelpers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ppk6cv7fzza4zkzyvzd3czq8rmsaxbn5-NUnit.Runners-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/g7r4n4ifagr5r6s2zn6cjplsq0y75jd6-Boogie-unstable-2017-01-03.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/g7r4n4ifagr5r6s2zn6cjplsq0y75jd6-Boogie-unstable-2017-01-03.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: explicitly search libGL path as fallback
Date: Sat, 31 Mar 2018 05:42:40 +0000
Message-ID: <38168.c377668187@nixpkgs.nixlore.dev>
In-Reply-To: <38168@nixpkgs.nixlore.dev>
References: <38168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38168#issuecomment-377668187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38168&attempt_id=7d95e624-8e34-4d22-98cd-fe2790eaa176)

Attempted: epoxy

Partial log (click to expand)
```
cannot build derivation '/nix/store/b0zcv4z95l9rmdx7wpwnj07850g16g3y-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/x3q1bz2h6knr67r12lkhdgldb8d54mf0-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/wbiwf39c55nwbv89kw91kj40c4bzwy8c-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/q9js7rk2yjryp08ni17h9xgskzljycnw-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/n35gwc3wrdhxh3whk5cmvggm9rk9vcsx-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/98lnkfrm8gsvj2cr279rijf0ai8l9y05-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/nq0k2j021018086ji7rmrvgy13l1r8km-apple-lib-Xplugin.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/18gm0ykxwj2092k4mwfaazij6xg67m8w-mesa-8.0.5.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/k3l5pj3rq9pv3h6fd54zkpa86fgyjdyc-epoxy-1.5.0.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/k3l5pj3rq9pv3h6fd54zkpa86fgyjdyc-epoxy-1.5.0.drv' failed
```

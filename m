From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge: 2.10.5 -> 2.11.0
Date: Wed, 28 Feb 2018 18:38:25 +0000
Message-ID: <36021.c369338636@nixpkgs.nixlore.dev>
In-Reply-To: <36021@nixpkgs.nixlore.dev>
References: <36021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36021#issuecomment-369338636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36021&attempt_id=ed692b86-878f-4f72-a9aa-3c22f6756988)

Partial log (click to expand)
```
cannot build derivation '/nix/store/kvkw13f2kr40m6wsn6mlpfhvisvyxbqk-kactivities-5.43.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/28hmbhdqxagq4fdrh7pdv4x2ax4g3w19-kdeclarative-5.43.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5p00cag7k0awygqvc8asi8rfxmmd8w7r-kdesignerplugin-5.43.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lhjv5a7mjnnwp4p8n9crgi1raj1vfz0i-knewstuff-5.43.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/15c423sjhn7rg97h7z9mn6pa7sg527dp-knotifyconfig-5.43.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i9vgb8c7sd0mfsmqs6lz1i6y5klp4crk-kparts-5.43.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w5hb3di4a6cdi1r66a2i8rqlzwd4d33h-plasma-framework-5.43.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bw0qsisyilzjgvprgiv2xdzrhzdrwaia-krunner-5.43.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qmggv08iwz0agpr1idi8jygla25drxvi-skrooge-2.11.0.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qmggv08iwz0agpr1idi8jygla25drxvi-skrooge-2.11.0.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16 -> 1.16.1
Date: Sat, 31 Mar 2018 20:48:04 +0000
Message-ID: <38251.c377722383@nixpkgs.nixlore.dev>
In-Reply-To: <38251@nixpkgs.nixlore.dev>
References: <38251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38251#issuecomment-377722383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38251&attempt_id=ea240d5b-8b08-4ebc-a0bc-3d67de5d95cc)

Attempted: automake

Partial log (click to expand)
```
cannot build derivation '/nix/store/vkndg8rlwbzx4kgpd3baalk7phfsd8ij-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/h9bipblxs39q272wyp7h78wvcx5q4hv2-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/nafhsh1wrixcflarbcf9l562l4r8n559-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/21zbn5mcni6r8ywifdwah9q2vf2jk3p7-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/xhls3x7f2m24iz2j1r0ymlhl48nc47fi-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/2b8nk7hwby9x13kh2f3c7k5y3rpq04vj-gnum4-1.4.18.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9r50m1lvgw69b5lmijpdwahhbfdyyzq3-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wydva87glaxb3v51d8dmgqqnf2mk3spx-autoconf-2.69.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/q3nhjlla2xzyniazy71b8nl3b577isd3-automake-1.16.1.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/q3nhjlla2xzyniazy71b8nl3b577isd3-automake-1.16.1.drv' failed
```

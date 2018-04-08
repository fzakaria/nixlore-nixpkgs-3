From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16 -> 1.16.1
Date: Sun, 08 Apr 2018 04:55:00 +0000
Message-ID: <38592.c379520338@nixpkgs.nixlore.dev>
In-Reply-To: <38592@nixpkgs.nixlore.dev>
References: <38592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38592#issuecomment-379520338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38592&attempt_id=e58b48fd-8904-40b0-bb9e-0ea356950543)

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

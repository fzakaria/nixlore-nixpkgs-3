From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macOS closure-size reduction
Date: Thu, 03 May 2018 19:35:59 +0000
Message-ID: <39940.c386411519@nixpkgs.nixlore.dev>
In-Reply-To: <39940@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940#issuecomment-386411519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39940&attempt_id=2c75c7e5-0586-452a-886f-80657e50249e)

Attempted: darwin.ICU, gettext

Partial log (click to expand)
```
cannot build derivation '/nix/store/lapwccz09d3qihp0cc46g31da8fs6l6m-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/w41wms11iw8v5rybsrjb0awanfbs9fdx-autoconf-2.69.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1mgbq1r7x38ql8xiz0wys8jllgrx783l-gettext-0.19.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/f4qpzqp5w2yczg3z2b03cs598hq6y3zy-automake-1.16.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9pj7hvbyqq7bkm8rs1kxb02bsp61gigd-perl-gettext-1.07.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nf382bgxa7zwfvrvnjp739kyvgks9ilx-help2man-1.47.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/zr1j64aqjjbv62c7ys4lk1yglcdgwj9j-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8r99c400kp0klj3b6lv34klim1y10wcw-cctools-port-895.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/7kszlq9j40x6bzqfs3m3dc7p3y1fz2fz-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
error: build of '/nix/store/1mgbq1r7x38ql8xiz0wys8jllgrx783l-gettext-0.19.8.drv', '/nix/store/7kszlq9j40x6bzqfs3m3dc7p3y1fz2fz-ICU-osx-10.10.5.drv' failed
```

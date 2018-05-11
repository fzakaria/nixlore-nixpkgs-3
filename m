From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: use a different mirror / archive
Date: Fri, 11 May 2018 15:19:23 +0000
Message-ID: <40354.c388395571@nixpkgs.nixlore.dev>
In-Reply-To: <40354@nixpkgs.nixlore.dev>
References: <40354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40354#issuecomment-388395571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40354&attempt_id=81f18b56-4727-49f3-a213-08c07630bc31)

Attempted: ncurses

Partial log (click to expand)
```
cannot build derivation '/nix/store/vvlswgr36zwx3yx084879gr26a7nmk54-cctools-port-895.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/n6rzk4lp9h9i0bp6l3zby2kby2frg2py-cctools-binutils-darwin.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/36zr78cqsfbm2zrjj2z5ivrkbb4fayrm-cctools-binutils-darwin-wrapper.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/yz5vcfjq9rqnlvj89czrn4nf7gy8sy6b-bash-4.4-p12.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4v54ww618l109rliyn973zhbdgjdg952-binutils-wrapper-9.9.9.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gb3li29praihhpmv5d999vpfr9vk0c63-clang-wrapper-9.9.9.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ir66kvaxjml1xsvffijvm6wzxq6sjwwa-stdenv-darwin-boot-3.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/sfk93kva8xh7h31s7z0hn8mvvwmxragv-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nvrl16ynmabq7lkqcpwq3zn79a12qjv0-ncurses-6.0-20171125.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/nvrl16ynmabq7lkqcpwq3zn79a12qjv0-ncurses-6.0-20171125.drv' failed
```

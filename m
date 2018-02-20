From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Tue, 20 Feb 2018 21:40:00 +0000
Message-ID: <34477.c367129327@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-367129327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34477&attempt_id=bda121f3-5793-4930-8a4d-9b3f4f09716b)

Partial log (click to expand)
```
cannot build derivation '/nix/store/cxbdi89w0mf1qza154c8wjkh0iiljyba-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4h0z7gf1kp0d8hn63z6815vf1sqp0g6s-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7gqxcb501bc40zys1d6c6q2ham5hyj9g-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/r9lrgmmmifclcca8zx6hbsj7f43i8m4l-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/b7zxd2j6rl32k3jppbr37sx4m9kcyy8v-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/09z9jb279qvhdxjivgx2riamm7dykzdc-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/bmnkdyrlnn1n5bb69l4vkgn9g2ilqaxi-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zbm15vyd3sfd139f25cdwwbk1188c9va-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/d8dfyb6b0n0i3gwyq1fdaiw8pavp0ih7-ncurses-6.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/d8dfyb6b0n0i3gwyq1fdaiw8pavp0ih7-ncurses-6.1.drv' failed
```

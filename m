From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxshmfence: 1.2 -> 1.3
Date: Tue, 20 Mar 2018 22:24:01 +0000
Message-ID: <37489.c374777763@nixpkgs.nixlore.dev>
In-Reply-To: <37489@nixpkgs.nixlore.dev>
References: <37489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37489#issuecomment-374777763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37489&attempt_id=a64ab589-986c-414f-8258-b44a7bae12c6)

Attempted: xorg.libxshmfence

Partial log (click to expand)
```
cannot build derivation '/nix/store/zmf8zanrk9miga4kf3r305s54a5rr6b0-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xbnfssid3i69j0indcsvxzi8vwcqd01p-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/y2hhjd036nwws9kj3kqpqjqs0plcqx6c-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/cmassphp7mldc8pwh09mpg21i0rslsys-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/wazf630rnc377n7dz1y7fkp9kipkkxx7-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/93fdzapai2h43vpblbamii7vpr3x0vff-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qh2s069hacb5njrc90vx9b015560gpw2-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/n03wha0q1ygbx6llan98f6jyvngiz0y3-xproto-7.0.31.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/y87vqj67dnwnhml3cv4bydvfcsbhw3rc-libxshmfence-1.3.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y87vqj67dnwnhml3cv4bydvfcsbhw3rc-libxshmfence-1.3.drv' failed
```

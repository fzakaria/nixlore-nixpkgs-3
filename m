From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14.1 -> 1.15
Date: Tue, 19 Jun 2018 20:51:55 +0000
Message-ID: <42263.c398541522@nixpkgs.nixlore.dev>
In-Reply-To: <42263@nixpkgs.nixlore.dev>
References: <42263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42263#issuecomment-398541522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42263&attempt_id=571bb41a-3c84-405c-96f9-582f27f986c0)

Attempted: gdbm

Partial log (click to expand)
```
cannot build derivation '/nix/store/h1gqi66h6v0kzihycjh7k14irjdyc89k-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ali8ns84kf41qjn0m0djb9i24g1widzn-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lfb5gj51gcbw1nfzay341fcj0d14xqvn-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/a4dmigq4vf1j57klf4m7ihmb30iism8g-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/kdl03vddrrbjapqy22fkl9jgbbdfllws-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/i3p0yxwf0jc0q1mw4w7mj3zn6m1l0lwg-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/0h58g2p6mmsr4xyxlb2zj0xdzympyfjk-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/j10blbnlqwz18g6qzcr244xsfmwyy5g1-stdenv-darwin.drv': 36 dependencies couldn't be built
cannot build derivation '/nix/store/jsihqc91akc0nxnkb0bfpby4sd8nsdfp-gdbm-1.15.drv': 2 dependencies couldn't be built
error: build of '/nix/store/jsihqc91akc0nxnkb0bfpby4sd8nsdfp-gdbm-1.15.drv' failed
```

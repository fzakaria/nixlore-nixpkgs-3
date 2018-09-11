From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: respect cross compilation for 18.09
Date: Tue, 11 Sep 2018 21:15:12 +0000
Message-ID: <46108.c420428048@nixpkgs.nixlore.dev>
In-Reply-To: <46108@nixpkgs.nixlore.dev>
References: <46108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46108#issuecomment-420428048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46108&attempt_id=9fe67b9b-ed59-46dd-856f-d773088766b5)

Attempted: stdenv

The following builds were skipped because they don't evaluate on x86_64-darwin: dhcpcd

Partial log (click to expand)
```
cannot build derivation '/nix/store/34w061dgh6rb31lhs60mg93v82qh1arb-cctools-port-895.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/knh9nayqr6y15r2mq3gzqvlhakh3kk28-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ygc58kc2xzf3vaxn98ygzd4rm8qp7fci-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/806gwymraxmd8favdz3qs13c0n79fvsh-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cfk18hqiw8y0h9fw6inj7ivdzbxg7dk7-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dylfb5nmsmczaih39crprqg91nzlgjk8-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/k7mrps05qnxvlghh2xg3ji0pdf3ssylc-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/724bry6jw2a8vb0abq6gxr4l82jg0cad-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/z9xdq92n2p9hbzkq1zqdj0fw5gni020d-stdenv-darwin.drv': 36 dependencies couldn't be built
error: build of '/nix/store/z9xdq92n2p9hbzkq1zqdj0fw5gni020d-stdenv-darwin.drv' failed
```

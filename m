From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext, libiconv: Make setup hook work for cross
Date: Fri, 23 Mar 2018 17:26:45 +0000
Message-ID: <37707.c375741385@nixpkgs.nixlore.dev>
In-Reply-To: <37707@nixpkgs.nixlore.dev>
References: <37707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37707#issuecomment-375741385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37707&attempt_id=5170da65-8da6-440b-89b2-834a93cfa703)

Attempted: gettext

Partial log (click to expand)
```
cannot build derivation '/nix/store/ww5z4wvcn32fslr93h3alqfz06dhsaxs-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ql13sg6gr86qii2ppbpvw9pgqh9qnx7b-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/z2pcd3p6w1xbc9189h983qg5racailbh-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pyr48mswx6mway6kcb7g32rm35pxnchr-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jgw3s3qq6gs9lyjgvl7cfv2nkb5sdjlv-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/sfwxml4fspmpq4bg50sl8qwhn69wksgj-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/5qbwzp1ybjvysn0sqfabrc7b18qk3kjc-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/3wzgcr1kmycr45cc1anfj0nsm1xmw46k-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kny31kqw6s0n0ns7avb5v4xmyk21qiwh-gettext-0.19.8.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/kny31kqw6s0n0ns7avb5v4xmyk21qiwh-gettext-0.19.8.drv' failed
```

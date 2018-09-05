From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bintools-wrapper, cc-wrapper: infer propagateDoc automatically
Date: Wed, 05 Sep 2018 21:19:04 +0000
Message-ID: <46119.c418885003@nixpkgs.nixlore.dev>
In-Reply-To: <46119@nixpkgs.nixlore.dev>
References: <46119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46119#issuecomment-418885003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46119&attempt_id=c423d050-52fe-4f7d-9ce4-548ec2fb2720)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/9w2ahaqdl9y8a0dpnkn6zll3gm55v2a7-help2man-1.47.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yh5c89g34rdc85050syn8wkfh2f70v05-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qbg9v6hw9fkdd1r9h22n3ihdscklgrdx-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/kk27kz3cxqvyrly28zzqz2mdbvbfwcf3-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/52ygs768ymfavvbgsyl783nzn116l9pc-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1wspdr4iiz5nj1bp7szn6qz8ir3dzdym-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/xs8f4lqq56hvpfcabwma5v1d5l90nrf8-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/h0h0c6ss11qpxdmqxdsalh5lbp1my4rb-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/filvacj4zdnnsjhw3d60qm324lhmmsdx-stdenv-linux.drv': 23 dependencies couldn't be built
error: build of '/nix/store/filvacj4zdnnsjhw3d60qm324lhmmsdx-stdenv-linux.drv' failed
```

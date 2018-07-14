From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost167: Add lockfree next_prior patch
Date: Sat, 14 Jul 2018 22:18:45 +0000
Message-ID: <43313.c405053545@nixpkgs.nixlore.dev>
In-Reply-To: <43313@nixpkgs.nixlore.dev>
References: <43313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43313#issuecomment-405053545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43313&attempt_id=cd259024-1aad-4c77-88e6-ace13ae6cf7f)

Attempted: boost167

Partial log (click to expand)
```
cannot build derivation '/nix/store/6w2pfix7kgz8winpm2fni2kawkvcl2wd-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/h2mrcyjjwyyl0sn8k5g9q6fj1v6q0rr1-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/790pjx4mmjr1mgabh3f4x8fqn7dwll5n-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/78bi80i5dn6sz3a7gs3j1jlr1jn0jl3c-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xs0j0a25q2dya99hh0gg3mrgzg3a3d1i-stdenv-darwin.drv': 36 dependencies couldn't be built
cannot build derivation '/nix/store/aybf4kag5nrqq19axagax5w1n2fpcg6f-expat-2.2.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/74qj6k60zji1sgspm0262c62kllsadln-icu4c-59.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/z9gdrjdzyrrv58pqr6bhxmmlq7gxbsr7-which-2.21.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/862wqsdgxpnmpykfz06mg941rszjrlx1-boost-1.67_0.drv': 10 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/862wqsdgxpnmpykfz06mg941rszjrlx1-boost-1.67_0.drv' failed
```

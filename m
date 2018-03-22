From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpg-error: fix on ARM
Date: Thu, 22 Mar 2018 23:53:08 +0000
Message-ID: <37665.c375494998@nixpkgs.nixlore.dev>
In-Reply-To: <37665@nixpkgs.nixlore.dev>
References: <37665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37665#issuecomment-375494998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37665&attempt_id=80c967e5-3efd-463e-8f99-17f5f8d38fd9)

Attempted: libgpgerror

Partial log (click to expand)
```
cannot build derivation '/nix/store/gcr6i5v7hcn4z8xj0nvz5yzlslmx40jk-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/21xxkm1a72jmclp7p4wck1g8c8vz13dv-gettext-0.19.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bg4fh1gia0448mbchgn9w6agvkkzdvla-openssl-1.0.2n.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hs1lqaqiwld52n008jlyqbrkqmm318q8-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/r1s4z5px5fmxp1b59xbcgrfyinj26lcd-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ij7rd99271rg3ymq02rhd3a31cdcxmac-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/5y7hffyhncild2ynbzlvwnbp5ls1xv1k-curl-7.59.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/26q8d2wp0jsk7fwqsg7wfmmzxykmc5iw-791177de023574223eddf7288eb7c5a0721ac623.patch.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xzl0sqs0f3djg8h76ch9j5jh5s95aqsp-libgpg-error-1.28.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xzl0sqs0f3djg8h76ch9j5jh5s95aqsp-libgpg-error-1.28.drv' failed
```

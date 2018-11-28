From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig: fix cross compilation
Date: Wed, 28 Nov 2018 11:21:59 +0000
Message-ID: <51172.c442413032@nixpkgs.nixlore.dev>
In-Reply-To: <51172@nixpkgs.nixlore.dev>
References: <51172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51172#issuecomment-442413032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51172&attempt_id=7f980e9d-3ecf-46e8-95c5-16e73263cde2)

Attempted: pkgsCross.aarch64-multiplatform.buildPackages.swig

Partial log (click to expand)
```
cannot build derivation '/nix/store/jdx4hcj3ywdvx57fshjkas5r1nhv8l7x-gnum4-1.4.18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5y9a2vzf4v8yqy1v1fxiaa5vdwsyc5yq-perl-5.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/71kyss56zs22qrvh46c69irf54dybz3r-autoconf-2.69.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/y7k2k8zjydkxhir3js7r37kyxkia22aa-bison-3.2.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2zr8drg8kc5xq03fwk0vw8i7ydl0w7km-perl5.28.0-gettext-1.07.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/64v28rd960f5g1xqh6karyz13l7svpj9-automake-1.16.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/76qsn9h0jnprx9n9zs026p6dggx3759r-help2man-1.47.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/5bskd77rfh2nni5kzs6g5splss93g0zi-libtool-2.4.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6xsrhxsqj2b7yjg1wbxmgx52wfsd1zqb-swig-3.0.12.drv': 5 dependencies couldn't be built
error: build of '/nix/store/6xsrhxsqj2b7yjg1wbxmgx52wfsd1zqb-swig-3.0.12.drv' failed
```

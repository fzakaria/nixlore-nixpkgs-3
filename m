From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Sat, 07 Apr 2018 18:26:00 +0000
Message-ID: <38563.c379489464@nixpkgs.nixlore.dev>
In-Reply-To: <38563@nixpkgs.nixlore.dev>
References: <38563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38563#issuecomment-379489464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38563&attempt_id=5848ae0b-3bf3-4250-93bb-eb5768f27745)

Attempted: gdbm

Partial log (click to expand)
```
cannot build derivation '/nix/store/hdfkhl9fyw4gvbr92ppa6hchimc05rk0-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4ppfnfqhrg7brys86q9dqb8znx8yfl3d-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/5bshm9xz3f7pinx6pw9h8i77yi9l56sa-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ds9bh4bdpc6vdj5v44jxgh3kdf45q6ap-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ic8vva9w7bn23h432dsgj4k8dm6f0r29-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rq7jsywfyfa7n9g2qrl8rm81lihri1dr-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/y6ihqdalmck0y9a608bbmmv1dpcpxx7c-curl-7.58.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/wvzl5vyq2hjmh10hllbwlkzvbipngmxz-gdbm-1.14.1.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/5gp1vrgg76w9y8xy1l50pdvhjkmpckzi-gdbm-1.14.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5gp1vrgg76w9y8xy1l50pdvhjkmpckzi-gdbm-1.14.1.drv' failed
```

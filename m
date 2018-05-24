From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.2.20 -> 0.3.0
Date: Thu, 24 May 2018 23:04:41 +0000
Message-ID: <41054.c391892352@nixpkgs.nixlore.dev>
In-Reply-To: <41054@nixpkgs.nixlore.dev>
References: <41054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41054#issuecomment-391892352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41054&attempt_id=3fb9fd29-340a-4a36-bfe0-f85847057203)

Attempted: openblas

Partial log (click to expand)
```
cannot build derivation '/nix/store/rk6whd5ppykad7ks84rb437ddzcya2lg-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/f2sy0zmhxv45av4jn3pb690ly6wkwzy4-texinfo-6.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/9g2x7fv9fj895bbi0r1mdr1gj5kkrfxl-gfortran-7.3.0.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/ycn7js21n8734gmw42m37myl5g185kjc-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/dim3j61k463d00xmd6w0mqdvc6mibxp4-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/3i7y2a0j5cv5j7sy2yhqzialzlbjcchc-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/0wqid6kqf0nqpppyzkghhcmmmg5h1v8h-gfortran-wrapper-7.3.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/qv78qyvy7r8ai8gzlzklj0mb6vpqbd9r-openblas-0.3.0.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/r7vh77gx80zywyx9f06gqx2xn8a97ymq-openblas-0.3.0.drv': 7 dependencies couldn't be built
error: build of '/nix/store/r7vh77gx80zywyx9f06gqx2xn8a97ymq-openblas-0.3.0.drv' failed
```

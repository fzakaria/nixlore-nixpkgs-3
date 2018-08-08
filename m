From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsscsi: 0.29 -> 0.30
Date: Wed, 08 Aug 2018 19:44:10 +0000
Message-ID: <44742.c411528547@nixpkgs.nixlore.dev>
In-Reply-To: <44742@nixpkgs.nixlore.dev>
References: <44742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44742#issuecomment-411528547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44742&attempt_id=03bb9b8b-2958-4ee6-8a03-9005c67a5bcf)

Attempted: lsscsi

Partial log (click to expand)
```
copying path '/nix/store/w03lwx8r49abg54k81ypg87ckqklgafd-libssh2-1.8.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ssr9dhrp11h4lnr35p05bbqc1ln5004d-coreutils-8.29' from 'https://cache.nixos.org'...
copying path '/nix/store/gncd1vwkz1l16qnvdr09cdvphr5agcz8-gnutar-1.30' from 'https://cache.nixos.org'...
acquiring/releasing lock: Resource deadlock avoided
copying path '/nix/store/qia4njnsr2zmlghd5wn0iz6drimy46xr-nghttp2-1.32.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/574ir3lcdcpff7wpv87686gav7lminmq-gcc-7.3.0' from 'https://cache.nixos.org'...
acquiring/releasing lock: Resource deadlock avoided
cannot build derivation '/nix/store/5ilgr8hrqszagrlbsiyq4wmqi32x8i54-lsscsi-0.30.tgz.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/35a9qak45f4k5m7sldzzy6kg7dkcrgxy-lsscsi-0.30.drv': 2 dependencies couldn't be built
error: build of '/nix/store/35a9qak45f4k5m7sldzzy6kg7dkcrgxy-lsscsi-0.30.drv' failed
```

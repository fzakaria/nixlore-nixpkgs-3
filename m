From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] numix-icon-theme-circle,numix-icon-theme-square: 17-12-25 -> 18-02-16, build GTK icon cache
Date: Sun, 04 Mar 2018 11:15:14 +0000
Message-ID: <36284.c370220755@nixpkgs.nixlore.dev>
In-Reply-To: <36284@nixpkgs.nixlore.dev>
References: <36284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36284#issuecomment-370220755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36284&attempt_id=5bcce706-f652-48e1-8700-e304902163dc)

Partial log (click to expand)
```
copying path '/nix/store/rpf7j7n3vbpa51a9y9c2izwb7il9660c-apple-framework-Cocoa' from 'https://cache.nixos.org'...
copying path '/nix/store/zgw3lgsciw8mr587r4r0fm11qjaakgzh-gtk+3-3.22.26-dev' from 'https://cache.nixos.org'...
100   146    0   146    0     0    266      0 --:--:-- --:--:-- --:--:--   266
output path '/nix/store/yd5ad6amiizcsbgpzghl4rzsvw0r2pf2-source' has r:sha256 hash '04j9w8za4qx295jy16m8rq308sannxsy0das55pfsgzjv30y5van' when '0q08q1czsk6h0dxqscbgryr12xaakp4zbch37z0jxpwh087gnq4f' was expected
100 1988k  100 1988k    0     0   705k      0  0:00:02  0:00:02 --:--:-- 1431k
unpacking source archive /private/tmp/nix-build-source.drv-1/18-02-16.tar.gz
output path '/nix/store/ccgh3m12nz9vpgn9hvziq422rfg7454v-source' has r:sha256 hash '18zmg5h3k6pz6156sbn0dwcskzx2m9liqpc7syyq943yr60liiyk' when '1gjwc0s6a7q1jby5bcwxkcmbs470m81y8s0clsm0qhcmcn1c36xj' was expected
cannot build derivation '/nix/store/6np8zf0b98xrflzqj497ia0c0yl8kdvf-numix-icon-theme-circle-18-02-16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ld1qf34dvya2835bmw5b3ppfhnha1crl-numix-icon-theme-square-18-02-16.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6np8zf0b98xrflzqj497ia0c0yl8kdvf-numix-icon-theme-circle-18-02-16.drv', '/nix/store/ld1qf34dvya2835bmw5b3ppfhnha1crl-numix-icon-theme-square-18-02-16.drv' failed
```

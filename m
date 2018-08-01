From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: fix the build with poppler-0.67.0
Date: Wed, 01 Aug 2018 07:46:03 +0000
Message-ID: <44283.c409482460@nixpkgs.nixlore.dev>
In-Reply-To: <44283@nixpkgs.nixlore.dev>
References: <44283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44283#issuecomment-409482460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44283&attempt_id=af01f08a-775e-404b-b187-f98c5e101f51)

Attempted: cups-filters, system-config-printer

Partial log (click to expand)
```
trying https://github.com/OpenPrinting/cups-filters/commit/219de01c61f3b1ec146abf142d0dfc8c560cc58e.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   814    0   814    0     0   2071      0 --:--:-- --:--:-- --:--:--  2071
fixed-output derivation produced path '/nix/store/8lsqp42m40sc1sdvhicqkmpngxvk2bg6-219de01c61f3b1ec146abf142d0dfc8c560cc58e.patch' with sha256 hash '0f0lql3rbm2g8mxrpigfyi8fb4i2g4av20g417jzdilp60jq0ny8' instead of the expected hash '0i503z6qa4m07qiaxfy81fpj9ybnswp7dkja2amv6m2n9pk45qqj'
cannot build derivation '/nix/store/1ghmmbdzfsw152qzx7b0q1v9hzaj44gj-cups-filters-1.20.4.drv': 1 dependencies couldn't be built
copying path '/nix/store/7xinm3hzili33mnq8609qrirv3g261ag-samba-4.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/ifbg4dawi1jwq0r3siqlmlgbif8r2y8h-python3.6-pysmbc-1.0.15.8' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/bwiixqijkxldwkpfqbg5qdx35nfs8737-system-config-printer-1.5.11.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1ghmmbdzfsw152qzx7b0q1v9hzaj44gj-cups-filters-1.20.4.drv', '/nix/store/bwiixqijkxldwkpfqbg5qdx35nfs8737-system-config-printer-1.5.11.drv' failed
```

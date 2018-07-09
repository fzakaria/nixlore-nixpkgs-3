From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: use standardized equivalent for canonicalize_file_name
Date: Mon, 09 Jul 2018 22:49:41 +0000
Message-ID: <43267.c403644274@nixpkgs.nixlore.dev>
In-Reply-To: <43267@nixpkgs.nixlore.dev>
References: <43267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43267#issuecomment-403644274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43267&attempt_id=3001e997-7af5-4a9e-9839-def87ce54376)

Attempted: pciutils

Partial log (click to expand)
```
cannot build derivation '/nix/store/bydkn80930s41yidl2a2il8bsrmpi609-help2man-1.47.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/pns5qsv4srzry9shcsj6wh1wbgc7i411-readline-6.3p08.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/z0f461s2nwsyv4j07ml7xnd4yhsc669j-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/3l0231gkag48ac2ypd3bwsqr51p0p5j9-python-2.7.15.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/42cnapg0pd49scagd1q5divckngdp7as-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/w75dmix7s9qavs96bk0x44p7kl96ggsa-libxml2-2.9.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xlpf5ipm79vdd4xmp92gy0yaah8ys6nj-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/iabnxsqfz08k3akd0fsn1zbjbqvl3amy-kmod-25.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/p5n1w9kbbx8nmlss954plzc5w1rwcawf-pciutils-3.6.0.drv': 5 dependencies couldn't be built
error: build of '/nix/store/p5n1w9kbbx8nmlss954plzc5w1rwcawf-pciutils-3.6.0.drv' failed
```

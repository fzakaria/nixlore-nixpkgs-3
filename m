From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: use standardized equivalent for canonicalize_file_name
Date: Mon, 09 Jul 2018 21:24:31 +0000
Message-ID: <43267.c403625264@nixpkgs.nixlore.dev>
In-Reply-To: <43267@nixpkgs.nixlore.dev>
References: <43267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43267#issuecomment-403625264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43267&attempt_id=536870c7-9f62-4199-860b-b670b9b7712c)

Attempted: pkgsMusl.pciutils

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/b07ibplws6d1axwv57hgkqa5x1cy4x4v-help2man-1.47.6.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/fk0ap2vs5fnkqlyb8dnb4pb431gydxag-readline-6.3p08.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/ahqz883aj2ip0njjjpx44ihm2krjvzq4-libtool-2.4.6.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/lil2ilasvajhhi3jj6qpqzmgjc7agii6-python-2.7.15.drv’: 10 dependencies couldn't be built
cannot build derivation ‘/nix/store/hx27gkagvcf10rx023p1041xpsbzj7ng-hook.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/szkznwygkqs9h36wi8slrnij76b3h8ha-libxml2-2.9.8.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/x2ydljvqj235114if74ql4a1n9a0r4qw-libxslt-1.1.32.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/bh664zs5lgxbndkgkkwn0ghs5zcna44v-kmod-25.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/90wqg18m5lnmbvf3nwgfnas6sz5257ad-pciutils-3.6.0.drv’: 5 dependencies couldn't be built
error: build of ‘/nix/store/90wqg18m5lnmbvf3nwgfnas6sz5257ad-pciutils-3.6.0.drv’ failed
```

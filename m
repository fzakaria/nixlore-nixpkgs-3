From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elementary-xfce-icon-theme: 0.12 -> 0.13
Date: Mon, 17 Sep 2018 22:47:00 +0000
Message-ID: <46809.c422196423@nixpkgs.nixlore.dev>
In-Reply-To: <46809@nixpkgs.nixlore.dev>
References: <46809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46809#issuecomment-422196423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46809&attempt_id=7e1a8dc6-5b11-4e1d-8f51-a83b08f8520e)

Attempted: elementary-xfce-icon-theme

Partial log (click to expand)
```
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/xlj033id9dw5g8ifyskvhh52bwz2s449-librsvg-2.42.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nfb968h86nsrb8sc956wrbbb2zfqk587-pango-1.42.1-dev' from 'https://cache.nixos.org'...
100   137    0   137    0     0    257      0 --:--:-- --:--:-- --:--:--   256
copying path '/nix/store/iqhfysn7yldnpii012ni8fs788pz8fcb-gtk+3-3.22.30-dev' from 'https://cache.nixos.org'...
100 6120k    0 6120k    0     0  2956k      0 --:--:--  0:00:02 --:--:-- 5989k
unpacking source archive /private/tmp/nix-build-source.drv-0/v0.13.tar.gz
fixed-output derivation produced path '/nix/store/p0ccwzrxhyk90skqi3q23srivxsrgsv9-source' with sha256 hash '1rzdyv8c77wjmsymxkn7z2z9yj9xk3hxmfkc86xd4izxh032qjym' instead of the expected hash '01hlpw4vh4kgyghki01jp0snbn0g79mys28fb1m993mivnlzmn75'
cannot build derivation '/nix/store/n59fkw1dv316zh3df6wq2lsp2bjadv1a-elementary-xfce-icon-theme-0.13.drv': 1 dependencies couldn't be built
error: build of '/nix/store/n59fkw1dv316zh3df6wq2lsp2bjadv1a-elementary-xfce-icon-theme-0.13.drv' failed
```

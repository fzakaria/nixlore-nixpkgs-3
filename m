From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: Refactor so we can upgrade PHP per platform
Date: Sat, 22 Sep 2018 15:56:10 +0000
Message-ID: <47162.c423753668@nixpkgs.nixlore.dev>
In-Reply-To: <47162@nixpkgs.nixlore.dev>
References: <47162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47162#issuecomment-423753668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47162&attempt_id=d1337fd4-0ff0-4c5c-9c4c-6667a27f0358)

Attempted: php71, php72

Partial log (click to expand)
```
these paths will be fetched (16.52 MiB download, 72.76 MiB unpacked):
  /nix/store/3dgg1sw9vfpaw26gwlzg4bh8s2ldsbpi-libmcrypt-2.5.8
  /nix/store/pjgmvl45cifa1isbc5q34jl3phgibihn-php-7.1.22
copying path '/nix/store/3dgg1sw9vfpaw26gwlzg4bh8s2ldsbpi-libmcrypt-2.5.8' from 'https://cache.nixos.org'...
copying path '/nix/store/pjgmvl45cifa1isbc5q34jl3phgibihn-php-7.1.22' from 'https://cache.nixos.org'...
/nix/store/pjgmvl45cifa1isbc5q34jl3phgibihn-php-7.1.22
/nix/store/sdq0msyf72h8mbc1x33jracas5331nrd-php-7.2.10
```

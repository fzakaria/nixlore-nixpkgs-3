From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages.phpc(bf|s): 3.3.1 -> 3.3.2
Date: Mon, 24 Sep 2018 15:16:51 +0000
Message-ID: <47272.c424012165@nixpkgs.nixlore.dev>
In-Reply-To: <47272@nixpkgs.nixlore.dev>
References: <47272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47272#issuecomment-424012165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47272&attempt_id=b0960160-ea20-467c-aa5b-3712c493d9f3)

Attempted: phpPackages.phpcbf, phpPackages.phpcs

Partial log (click to expand)
```
/nix/store/cz8xwi6lmz86lbhj7a1nzlhz2n8j6i9f-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/cz8xwi6lmz86lbhj7a1nzlhz2n8j6i9f-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/cz8xwi6lmz86lbhj7a1nzlhz2n8j6i9f-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/cz8xwi6lmz86lbhj7a1nzlhz2n8j6i9f-stdenv-darwin/setup: fork: Resource temporarily unavailable
/nix/store/cz8xwi6lmz86lbhj7a1nzlhz2n8j6i9f-stdenv-darwin/setup: fork: Resource temporarily unavailable
builder for '/nix/store/aabsi3xp6bb96n5m4n35bv1hgn9hzps3-phpcbf.phar.drv' failed with exit code 254
builder for '/nix/store/7yrwcl0j358zc4idy5h8pn50rrxqg28w-phpcs.phar.drv' failed with exit code 254
cannot build derivation '/nix/store/6ncrvigk12b6vxddk804zznm4s9vx4i5-phpcbf-3.3.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7w08pi1b80vrjbxs7af78qp9dxsbg0z8-phpcs-3.3.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6ncrvigk12b6vxddk804zznm4s9vx4i5-phpcbf-3.3.2.drv', '/nix/store/7w08pi1b80vrjbxs7af78qp9dxsbg0z8-phpcs-3.3.2.drv' failed
```

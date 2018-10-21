From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport 18.09] nextcloud module: init
Date: Sun, 21 Oct 2018 13:19:33 +0000
Message-ID: <47859.c431668166@nixpkgs.nixlore.dev>
In-Reply-To: <47859@nixpkgs.nixlore.dev>
References: <47859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47859#issuecomment-431668166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47859&attempt_id=3021cf02-b01d-4d35-917c-541bdb68d879)

Attempted: nextcloud

Partial log (click to expand)
```
copying path '/nix/store/qfag24z6xsr6jkyi8gb4cv62rp945rbk-gnumake-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/95bw3cdcgc8c0rrvqwvhvc805pdv7rmx-stdenv-darwin' from 'https://cache.nixos.org'...
building '/nix/store/h9vvmpb7jg4ivacfv5dj45ss68zsj5yv-nextcloud-14.0.3.drv'...
/nix/store/nsi1xkmlk3dd51ln3jyv2dmgzpj9miwx-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/nsi1xkmlk3dd51ln3jyv2dmgzpj9miwx-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/nsi1xkmlk3dd51ln3jyv2dmgzpj9miwx-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/nsi1xkmlk3dd51ln3jyv2dmgzpj9miwx-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/nsi1xkmlk3dd51ln3jyv2dmgzpj9miwx-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/h9vvmpb7jg4ivacfv5dj45ss68zsj5yv-nextcloud-14.0.3.drv' failed with exit code 254
error: build of '/nix/store/h9vvmpb7jg4ivacfv5dj45ss68zsj5yv-nextcloud-14.0.3.drv' failed
```

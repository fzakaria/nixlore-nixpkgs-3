From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idrisPackages.{categories,derive}: Use upstream instead of forks
Date: Fri, 26 Oct 2018 12:22:10 +0000
Message-ID: <49143.c433389471@nixpkgs.nixlore.dev>
In-Reply-To: <49143@nixpkgs.nixlore.dev>
References: <49143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49143#issuecomment-433389471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49143&attempt_id=a6a7ce2f-de94-42e9-9165-7ce7488b8340)

Attempted: idrisPackages.derive, idrisPackages.categories

Partial log (click to expand)
```
cannot build derivation '/nix/store/s2818w7rbfyjgjjlsdwplhx94s6sn1s2-idris-prelude-1.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nv8w2qasdcm536dlrcxlnn6ybyqsq4lm-idris-1.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x2cdyx7x9c3cv9if7rqq03ncavpf1a1w-idris-base-1.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2zcyc34kpfl0fns25az4z8g20jymb437-idris-1.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/yiwqds8a62dzm88rd09nfs0c54ria23h-idris-categories-2018-07-02.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/kxy2dsgjw12sirippfwi9f2ih7cf4a0f-idris-contrib-1.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/aa265cjq6rzvk4hy4dc6cfhzwzqqxk93-idris-pruviloj-1.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rs5lj0b6ibwb89p9vh0shqm08n7mc4si-idris-1.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4md3khyvy6zj8j0jkrkpnsk6g9wck5zk-idris-derive-2018-07-02.drv': 5 dependencies couldn't be built
error: build of '/nix/store/4md3khyvy6zj8j0jkrkpnsk6g9wck5zk-idris-derive-2018-07-02.drv', '/nix/store/yiwqds8a62dzm88rd09nfs0c54ria23h-idris-categories-2018-07-02.drv' failed
```

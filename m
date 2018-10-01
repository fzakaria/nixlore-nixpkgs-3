From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Use nix instead of nixUnstable
Date: Mon, 01 Oct 2018 08:05:34 +0000
Message-ID: <47582.c425821957@nixpkgs.nixlore.dev>
In-Reply-To: <47582@nixpkgs.nixlore.dev>
References: <47582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47582#issuecomment-425821957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47582&attempt_id=40f876f4-f272-4ad3-9e9e-07095654f110)

Attempted: dockerTools.examples

Partial log (click to expand)
```
cannot build derivation '/nix/store/bad006sb36cp9n6y4dzmg03v7nbr21ay-docker-layer-nginx-container.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/32h3kw0xlwa1glrcxp978jaq5yw8xf77-docker-layer-redis.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6gk18szh7b7n6rszcni9nvxcy4f14hqg-docker-layer-runAsRootExtraCommands.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4pqg4sy61p3gnh8145pvmprigblahraa-runtime-deps.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lhmxi2gy6v2ayxidqrybpg45h15knizx-runtime-deps.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rsf7q9rkhkc9z043ky2cckjb5lxx6c0b-runtime-deps.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0ix5f27n2z0825znj8hz071jjzjxnryj-docker-image-nginx-container.tar.gz.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jzids872w4j0kkqa612b72ds929pvibj-docker-image-redis.tar.gz.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cn158fic59am8prvk6zg3lmhmgbk3jxl-docker-image-runAsRootExtraCommands.tar.gz.drv': 2 dependencies couldn't be built
error: build of '/nix/store/0ix5f27n2z0825znj8hz071jjzjxnryj-docker-image-nginx-container.tar.gz.drv', '/nix/store/7yc3rs4s025miymhg6mb9dwqvha6zadd-docker-image-unstable-date.tar.gz.drv', '/nix/store/cn158fic59am8prvk6zg3lmhmgbk3jxl-docker-image-runAsRootExtraCommands.tar.gz.drv', '/nix/store/jdq36lv1wynn6wcraczv11xzf437vaq8-docker-image-editors.tar.gz.drv', '/nix/store/jzids872w4j0kkqa612b72ds929pvibj-docker-image-redis.tar.gz.drv', '/nix/store/kg50miv5ray6dsqihr4c71gqj372lpka-docker-image-onTopOfPulledImage.tar.gz.drv', '/nix/store/kr5x8mzxrkwg6na7jwf58j0kvqchk146-docker-image-nix.tar.gz.drv', '/nix/store/l1k8gfygxqlfnrs3y3qr3cmj2p64ia66-docker-image-bash.tar.gz.drv', '/nix/store/z87vkc7fybczzb986zn26ckld6gysnaf-docker-image-layered-image.tar.gz.drv' failed
```

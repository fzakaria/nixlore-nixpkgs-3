From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Pin go to 1.9
Date: Sun, 25 Feb 2018 18:19:01 +0000
Message-ID: <35539.c368331420@nixpkgs.nixlore.dev>
In-Reply-To: <35539@nixpkgs.nixlore.dev>
References: <35539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35539#issuecomment-368331420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35539&attempt_id=fa277dd8-3f0d-423d-91b4-09f03c968bb7)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/lvzndaim8rpi7yj5mdxy8h41fnxp6vqa-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/mba3mnc9ma5xaxgqsglvrkynralkzbvh-stage-1-init.sh.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/30nmr2r0dwkrh2h3bavs3w5wy3frf3rj-initrd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/rfqffk0yjp6r50vn54qrs11wa142ml54-nixos-system-docker-18.03.git.2e82275.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/wdqy5iwl4ynv7b1p7b384kan49cplpn0-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/38p1c16lks2n5b82fn4wfr90q3hgd44k-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/h62wv68lmfl0hcqhac3c7pfv676960ab-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/ki544y3jngfacicijmnlpz1ls01ylm3a-nixos-test-driver-docker.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wxwgrf248qknhw30g05yjwlszjbg6zbk-vm-test-run-docker.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wxwgrf248qknhw30g05yjwlszjbg6zbk-vm-test-run-docker.drv’ failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.5 -> 1.1.6
Date: Mon, 11 Jun 2018 17:52:09 +0000
Message-ID: <41845.c396329007@nixpkgs.nixlore.dev>
In-Reply-To: <41845@nixpkgs.nixlore.dev>
References: <41845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41845#issuecomment-396329007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41845&attempt_id=dd6f5dfe-1d96-425e-a8a5-99480d1f1f23)

Attempted: tests.borgbackup

Partial log (click to expand)
```
cannot build derivation '/nix/store/ph46687y7943iz8l8n5gpc3qwyajy4bz-nixos-system-server-18.09.git.adb98be.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j5cl7zvdqmxxy7jv6bgrzq4pkhzm2pz4-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vs9irdfadik79210i8cgiz1dlspmxz7l-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hn6lw9vk0hfwfafsx7cfv0kb4gbfy0qg-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r11j6b02hp15k80ibgm8zwcv14qj4138-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4bfg8pph71y2cc6brabn11iy171vwbxk-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zr5bdxp3cafwv8zhydf250sm6xqcvr1g-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7ldnz8jvvz2fk8mn3wh2h37g9wykg74v-nixos-test-driver-borgbackup.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yri5ngvgqymvqd4xnznf9dx23yxf208n-vm-test-run-borgbackup.drv': 1 dependencies couldn't be built
error: build of '/nix/store/yri5ngvgqymvqd4xnznf9dx23yxf208n-vm-test-run-borgbackup.drv' failed
```

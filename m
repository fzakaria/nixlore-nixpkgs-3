From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos home-assistant: a couple of fixes
Date: Sun, 18 Mar 2018 16:05:45 +0000
Message-ID: <36338.c374011025@nixpkgs.nixlore.dev>
In-Reply-To: <36338@nixpkgs.nixlore.dev>
References: <36338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36338#issuecomment-374011025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36338&attempt_id=57dfce65-8d8d-434f-9bf5-cb9eb1402077)

Attempted: tests.home-assistant

Partial log (click to expand)
```
building path(s) ‘/nix/store/fgngibgsw9ghnvmmqam17ndc4i05dflk-unit-udisks2.service’
cannot build derivation ‘/nix/store/z8r37d2ivl09shg8fsyn4yisdgcv53ca-system-units.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/7xs56nl0dkc92vqgmc6hxl66i8xzchgz-etc.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/rdvbyrcwk9xy1jng9rg8alb3vc269s0v-nixos-system-hass-18.09.git.a13e4ff.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/2i0ffw4knc8ahlirnjhx6y0canhp9cph-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3yf8rizziv0f3420l83xgg3d24hw5jfr-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/kckfcabqy3r0w9b05zxp3bb3bdzqqgbn-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/l0ypz42cwypba8ahdmn51ips8snh30z1-nixos-test-driver-home-assistant.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/yir3pfn8mvr5smrdr36acb64h0jvgniz-vm-test-run-home-assistant.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/yir3pfn8mvr5smrdr36acb64h0jvgniz-vm-test-run-home-assistant.drv’ failed
```

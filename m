From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: test MQTT configuration
Date: Sat, 17 Feb 2018 20:59:07 +0000
Message-ID: <35084.c366470944@nixpkgs.nixlore.dev>
In-Reply-To: <35084@nixpkgs.nixlore.dev>
References: <35084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35084#issuecomment-366470944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35084&attempt_id=65c10f3a-317e-4150-8fa4-26ac28ee7381)

Partial log (click to expand)
```
building '/nix/store/wql8b3z260w6ys7vyj4zh24davcspq6g-unit-home-assistant.service.drv'...
cannot build derivation '/nix/store/ip54k38qsmbzd4mcf42izs9dd8ggb4hi-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0c2px75mspbkwl071f7x1d5wzwwiadpw-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/b2609i28rzxxys2wwaz0p646rhk4gy2q-nixos-system-hass-18.03.git.98dbe97.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/80cs8gbgl3a25cj6088vsll9gkfhk4za-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0hpfmlvld8bf88fkxf1ac95wwv6s0gkx-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8js8x0l202jqy5gvckm1m3giq9ywlx99-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w6z6faasjsbf7p95rbq87jq0f1wc1xv9-nixos-test-driver-home-assistant.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h54wqd559fnli40zlkpy58prcz8602kk-vm-test-run-home-assistant.drv': 1 dependencies couldn't be built
error: build of '/nix/store/h54wqd559fnli40zlkpy58prcz8602kk-vm-test-run-home-assistant.drv' failed
```

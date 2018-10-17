From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.4 -> 5.3.1
Date: Wed, 17 Oct 2018 14:57:53 +0000
Message-ID: <48631.c430662927@nixpkgs.nixlore.dev>
In-Reply-To: <48631@nixpkgs.nixlore.dev>
References: <48631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48631#issuecomment-430662927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48631&attempt_id=da7e4637-341f-4a08-8666-8cec20b43578)

Attempted: tests.grafana

Partial log (click to expand)
```
cannot build derivation '/nix/store/fdpl2aplqng1hjy27138c448f32hynw9-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/5fdmy96998692mnskpklv4nmaljqqq9i-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/skcr0isq480nyi2ahirfbhyq6r5pjh4j-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/i269f1kbn8x05kb8rif1dz9mismx8xqd-nixos-system-machine-19.03.git.ab919ae.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/92ykik2hkjprn5dfjymiqddqfvjjxw9w-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gd8f5fz064byi824gy8y61d5lzc4ph9r-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hy11rcsd7nygp5vpqzcfsgr0h9a7j6ss-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i71fmsgq68a4b809c7ajxy5pr2xkh50v-nixos-test-driver-grafana.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sbrnip715bjzwhqn7jn708gfn8h1znhp-vm-test-run-grafana.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sbrnip715bjzwhqn7jn708gfn8h1znhp-vm-test-run-grafana.drv' failed
```

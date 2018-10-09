From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] accountsservice: 0.6.50 -> 0.6.54
Date: Tue, 09 Oct 2018 21:52:27 +0000
Message-ID: <48112.c428365794@nixpkgs.nixlore.dev>
In-Reply-To: <48112@nixpkgs.nixlore.dev>
References: <48112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48112#issuecomment-428365794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48112&attempt_id=b8bd743e-c04a-4ea2-b36b-2348a782e295)

Attempted: tests.gnome3

Partial log (click to expand)
```
building '/nix/store/1wxg3dmpk4v2aqbf0wkq71x5gy8wrbbv-xsession-wrapper.drv'...
building '/nix/store/6hc3108dzmqk2a0hb2xv7iinsaxdjyns-lightdm.conf.drv'...
cannot build derivation '/nix/store/hn7xsziwdl5irsi1vsyial6gkc9kzpzq-etc.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/krf5r4l40g0fk8y5ngjarrwnrv2s5n2r-nixos-system-machine-19.03.git.95083fd.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9lqwgxvsx5qi2q29ssy650rngmhb8j77-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0fvc1z1kk47zcimdvb4imwj423j485gv-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/a7c08d1lwv747mc4x302b26267ln0fs5-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9p377jq6dgb5a9xx6cvx7nm1dazz7kb7-nixos-test-driver-gnome3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z11wpcxk0zwmxy5zi00mwqgwflm3aa4c-vm-test-run-gnome3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z11wpcxk0zwmxy5zi00mwqgwflm3aa4c-vm-test-run-gnome3.drv' failed
```

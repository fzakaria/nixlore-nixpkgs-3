From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.10.3 -> 0.10.4
Date: Sat, 11 Aug 2018 14:55:08 +0000
Message-ID: <44898.c412280299@nixpkgs.nixlore.dev>
In-Reply-To: <44898@nixpkgs.nixlore.dev>
References: <44898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44898#issuecomment-412280299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44898&attempt_id=2ea6038e-389d-4cc4-9573-8544b88b28bd)

Attempted: tests.vault

Partial log (click to expand)
```
cannot build derivation '/nix/store/hj64724q8yry9g755d195mwz03wq9qn5-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/q6glqxqrkmyk6jmy5mp00c0jj5p3xz9q-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jin80y97524arw8k2vk12inwfscywl6y-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8n5wf122ac26gy5ak7zwa0r83hsvnyil-nixos-system-machine-18.09.git.9fcfc00.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/22wbvc832ygg1xhan7yhwlqjrg0jma2h-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y4h5zn66x43nz1j1n487rbjy0jkyanzj-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wsvwvaalm9gkskllbhnrgynrwmy8dhvb-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jkq35x46fwzzby5sgvnfm8vfralcbf4l-nixos-test-driver-vault.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fnxgp2jfxm1xrvrr2lbp8rxak67jdv1r-vm-test-run-vault.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fnxgp2jfxm1xrvrr2lbp8rxak67jdv1r-vm-test-run-vault.drv' failed
```

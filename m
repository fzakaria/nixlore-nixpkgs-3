From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.6p1 -> 7.7p1
Date: Wed, 23 May 2018 11:59:50 +0000
Message-ID: <40967.c391321042@nixpkgs.nixlore.dev>
In-Reply-To: <40967@nixpkgs.nixlore.dev>
References: <40967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40967#issuecomment-391321042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40967&attempt_id=157e70d8-13a5-4269-89c8-0d532371d1cc)

Attempted: tests.nix-ssh-serve, tests.openssh, tests.initrd-network-ssh

The following builds were skipped because they don't evaluate on x86_64-linux: tests.ssh-keys

Partial log (click to expand)
```
cannot build derivation '/nix/store/nwpb5l4r1ficr5yrgbbjrsfl9601cgc5-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v44z8vfd595vbckwxzm4gylwqzii1xhr-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xkf3wgxllf6bvw4nzj9f9vb3rz6dwj93-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/flyp37plr4sgcgf3m8wdih7ll811ckrs-nixos-test-driver-initrd-network-ssh.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z6zb0jjnr3w7g3jmphn1zxpn918dcww1-nixos-test-driver-nix-ssh-serve.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wh3320ksq8vdqa12gf5x6hw34ccl6axq-nixos-test-driver-openssh.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9s31r6s9vjynfldvbyp1sl97yfr3vfi2-vm-test-run-initrd-network-ssh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4q3lqm7f1idzrwkabcfw8hjsr8igh278-vm-test-run-nix-ssh-serve.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2lgw4s32x3h61k8jmmlpmzkx8ymd1159-vm-test-run-openssh.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2lgw4s32x3h61k8jmmlpmzkx8ymd1159-vm-test-run-openssh.drv', '/nix/store/4q3lqm7f1idzrwkabcfw8hjsr8igh278-vm-test-run-nix-ssh-serve.drv', '/nix/store/9s31r6s9vjynfldvbyp1sl97yfr3vfi2-vm-test-run-initrd-network-ssh.drv' failed
```

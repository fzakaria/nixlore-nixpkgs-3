From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add user/group options, fix pidfile path
Date: Fri, 13 Apr 2018 09:57:03 +0000
Message-ID: <38820.c381087160@nixpkgs.nixlore.dev>
In-Reply-To: <38820@nixpkgs.nixlore.dev>
References: <38820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38820#issuecomment-381087160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38820&attempt_id=c30ec0ce-7db2-41ca-8813-4eabfa9910ed)

Attempted: tests.prosody

Partial log (click to expand)
```
cannot build derivation '/nix/store/1qfxxq5zknf36r503979xk3xb4s7wn0q-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p70rjwwi7y6k2gxh0wprsaard4pa0wh1-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7md0p3072i2bylq4r66cq7gkablm52kh-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/il8pcycpb0azyg27jscfg71ggajyj6sv-nixos-system-machine-18.09.git.c301075.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5nf5g9hs465snp61n206fr3hfybxn62y-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9i2gjvh8nspdhd27q67jvx55dfw0ih9n-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/05g18a4ldkw9avaijqhr6vkdskc396xk-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ii5wr7rr08ckz9rj91mvqvj4k9srxhhc-nixos-test-driver-prosody.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k3r7j4903flvvhh61j251f88gbyc7cb2-vm-test-run-prosody.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/k3r7j4903flvvhh61j251f88gbyc7cb2-vm-test-run-prosody.drv' failed
```

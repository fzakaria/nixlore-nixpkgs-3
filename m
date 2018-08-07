From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.plasma5: Make activationscript use absolute path to
Date: Tue, 07 Aug 2018 08:10:09 +0000
Message-ID: <44544.c410972199@nixpkgs.nixlore.dev>
In-Reply-To: <44544@nixpkgs.nixlore.dev>
References: <44544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44544#issuecomment-410972199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44544&attempt_id=f2e12506-4f1e-4689-85c6-b1aadd323797)

Attempted: tests.plasma5

Partial log (click to expand)
```
building '/nix/store/ib52bc4n7r4xkpdc92m3r85fsqj0q7xa-xkb-validated.drv'...
building '/nix/store/n1vxqpn3rh80cvppj9id8zwlahp4vqvq-xscreensaver.pam.drv'...
cannot build derivation '/nix/store/fdj35z0pzb9q1g33dkmjygfn05qrc5qp-etc.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/ln1d7pwx59p3h7l2jwaavwygrn2qk5mg-nixos-system-machine-18.09.git.86fd9aa.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/85v1njp49hx8f9s169ink0fg3zl05r4r-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m0fqskhvl82xhl6r9c899ra5cg80b9v1-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vqqq70vyzzzp2h6cwzay5xcvc4v3a3av-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/aik6w7xp29sr2rc9nmkc08m8r6l106dy-nixos-test-driver-plasma5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/c2i0jpqg15imkqz7kd2kbvcgcj2avbvs-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c2i0jpqg15imkqz7kd2kbvcgcj2avbvs-vm-test-run-plasma5.drv' failed
```

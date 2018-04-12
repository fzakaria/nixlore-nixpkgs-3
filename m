From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot module: test dovecot's LDA
Date: Thu, 12 Apr 2018 01:51:42 +0000
Message-ID: <38816.c380649181@nixpkgs.nixlore.dev>
In-Reply-To: <38816@nixpkgs.nixlore.dev>
References: <38816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38816#issuecomment-380649181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38816&attempt_id=5abafee1-f75c-411c-a924-3f08da68a89d)

Attempted: tests.dovecot

Partial log (click to expand)
```
building '/nix/store/l69i5622d6dcm5xqm5ghgg9yxxybs39d-system-units.drv'...
building '/nix/store/fqvnaavw59qfdm5726gkcj42ibaffy5q-user-units.drv'...
cannot build derivation '/nix/store/dqbjvzp5yfwlr9k5shbkdc7xw2msjgxf-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3a5p5aj2xdh2sj3cf1b203jiz3hfw45f-nixos-system-machine-18.09.git.88b813f.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/zx73k9qs328nkgnkjyyaz8apqnayn97f-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r7x9q6y9wryax796hci5ah37wppdxmml-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f2kpp8p085j44riirz7jmvxv10shcgv5-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/72y07999gh0lz08v3rsnc51xqv24j8lk-nixos-test-driver-dovecot.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jpwpmk2c2z7mysrd9rhwc6f2374pc6ps-vm-test-run-dovecot.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jpwpmk2c2z7mysrd9rhwc6f2374pc6ps-vm-test-run-dovecot.drv' failed
```

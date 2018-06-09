From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gnome3: switch to lightdm
Date: Sat, 09 Jun 2018 15:56:48 +0000
Message-ID: <41742.c395979556@nixpkgs.nixlore.dev>
In-Reply-To: <41742@nixpkgs.nixlore.dev>
References: <41742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41742#issuecomment-395979556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41742&attempt_id=c880637b-b7aa-49f3-9cb2-963dd4e6bbac)

Attempted: tests.gnome3

Partial log (click to expand)
```
cannot build derivation '/nix/store/v1xcxglvxzggmp09g6zl6dl8h213i69c-system-units.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/hi0khvrpaz39p9ac2yl73as28r8z8gxq-user-units.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/ci4k1rab96g2da35qdlkaazwlm3v1yhg-etc.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/46ah8j6j6nazf7w65amgsih0jkfj4vi4-nixos-system-machine-18.09.git.c446c25.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zdg2p1vl9cpvbmbc57j1vv9957vf7lx4-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f3m0fiml9whl9ylw26b542nciccvnwwl-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/awsm3ql9af067nb9vd0cfh387ypi53h1-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/phfdqixi639dhr3zcp1zxpfzm9nsp7nd-nixos-test-driver-gnome3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fv97268wr1nw0njlw74nlfvmn0ypzm7f-vm-test-run-gnome3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fv97268wr1nw0njlw74nlfvmn0ypzm7f-vm-test-run-gnome3.drv' failed
```

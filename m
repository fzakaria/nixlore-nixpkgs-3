From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1-P2 -> 9.12.2
Date: Tue, 17 Jul 2018 02:27:06 +0000
Message-ID: <43648.c405439267@nixpkgs.nixlore.dev>
In-Reply-To: <43648@nixpkgs.nixlore.dev>
References: <43648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43648#issuecomment-405439267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43648&attempt_id=b25815ce-3f85-43bd-a20b-368c8f9bbb89)

Attempted: tests.bind

Partial log (click to expand)
```
building '/nix/store/ac3lg0lj2p71w7iq4578hczjyv2bd9xv-xlock.pam.drv'...
building '/nix/store/rb8v6ycyddk7jdccpkb1836i01iiy47a-xscreensaver.pam.drv'...
cannot build derivation '/nix/store/2as4ivmvwyjj94hnv54wim9pk5c7ygz0-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4v32sgragxpi9gk7mv3k38l5pi3gm14i-nixos-system-machine-18.09.git.d6a9a93.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/11nkcc18bqgcl3nqzk0zf48frf9hp5p4-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qbcdhh0nd3rksy3a95xxpvyg7i1ajmh6-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wvvakjcwsp5fcxnzc0s7ql2p40vf4lvp-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xjij0wwr6g9i9fk336ya8nwinxqpp5v3-nixos-test-driver-bind.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6ssh9xn2ss26l6jzcchaazcd8qx0czac-vm-test-run-bind.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6ssh9xn2ss26l6jzcchaazcd8qx0czac-vm-test-run-bind.drv' failed
```

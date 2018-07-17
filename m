From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1-P2 -> 9.12.2
Date: Tue, 17 Jul 2018 03:02:36 +0000
Message-ID: <43648.c405444599@nixpkgs.nixlore.dev>
In-Reply-To: <43648@nixpkgs.nixlore.dev>
References: <43648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43648#issuecomment-405444599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43648&attempt_id=3e2b0d31-3001-4b73-b647-e191f4023474)

Attempted: tests.bind

Partial log (click to expand)
```
cannot build derivation '/nix/store/h9px9b7i03mx2gmcs3m3a174l7q7la95-system-units.drv': 1 dependencies couldn't be built
building '/nix/store/gcnfvjlrj4sjmll9lrsah7cmllp6nc0c-user-units.drv'...
cannot build derivation '/nix/store/csy8mddmhx7zscrbxz5vazigs3nd65qi-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l4s5g8gqm3f7zk0x8impv72f6z7gqvyn-nixos-system-machine-18.09.git.d6a9a93.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d1cfixigynw3wnyivh34v2fnwi2ar1yd-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yrhp4md66bvrnykhn0gad11ns9gspzb7-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9ncsb7qhr0lcfg4gywdab7qjl8a294hq-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/929mnb3598v3idsky93vhhjiiflz2vb8-nixos-test-driver-bind.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pikyddh3rkaf9k0r8iihii3ym3grxzsj-vm-test-run-bind.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pikyddh3rkaf9k0r8iihii3ym3grxzsj-vm-test-run-bind.drv' failed
```

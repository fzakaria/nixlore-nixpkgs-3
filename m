From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kerberos_server: allow choosing MIT or Heimdal
Date: Mon, 16 Jul 2018 11:43:36 +0000
Message-ID: <31832.c405221009@nixpkgs.nixlore.dev>
In-Reply-To: <31832@nixpkgs.nixlore.dev>
References: <31832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31832#issuecomment-405221009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31832&attempt_id=45b096ca-b76b-45b5-8763-124cba989e61)

Attempted: tests.kerberos.mit, tests.kerberos.heimdal

Partial log (click to expand)
```
cannot build derivation '/nix/store/29vmgz987ca347dnm4m2x5z3k0cdl12v-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1q4pnk7y1raidpvz4l2nxp594jqx9g5b-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/26lbji6i8l6d0m6lm8a711a8ds6nqdrm-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0wipkzbfxg6lpf6q7wq4y4ys19zc3367-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/40pbxw3vgzq22ip1y8dc5fswsv6f8nm7-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3v4lsps8hqzmvlq6fjrw46kzmfs3x6ac-nixos-test-driver-kerberos_server-heimdal.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8lp4afwavh4by91jkk9cragk80s6kghl-nixos-test-driver-kerberos_server-mit.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xicpqi4vyy5f4vixrl2wv82q9lr1hpdk-vm-test-run-kerberos_server-heimdal.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kr6wdw04agly5xwxsb4n0q2mh3gpw7bm-vm-test-run-kerberos_server-mit.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kr6wdw04agly5xwxsb4n0q2mh3gpw7bm-vm-test-run-kerberos_server-mit.drv', '/nix/store/xicpqi4vyy5f4vixrl2wv82q9lr1hpdk-vm-test-run-kerberos_server-heimdal.drv' failed
```

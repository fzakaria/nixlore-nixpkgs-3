From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.0.1 -> 2.3.1
Date: Wed, 28 Mar 2018 15:44:42 +0000
Message-ID: <38000.c376934908@nixpkgs.nixlore.dev>
In-Reply-To: <38000@nixpkgs.nixlore.dev>
References: <38000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38000#issuecomment-376934908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38000&attempt_id=e023c957-69f9-4b8b-b350-2de3f4bfcd24)

Attempted: tests.dovecot

Partial log (click to expand)
```
building path(s) ‘/nix/store/0rad2ngfi2sfmmj4az3pbbs31wz7xcpd-etc’
building path(s) ‘/nix/store/rzfs9wyal48x7yy8g8wp5fz4vc8h0y8q-nixos-system-machine-18.09.git.98664f0’
building path(s) ‘/nix/store/alh5c6g727a4sjgh98xf48plawhgsdxc-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/nxsawmj0narmm40j1g4n0mswk39g785k-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/yr8wpmynmn9lf8s75ck8rwv32fbnfjv6-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/r1h709xv1vq0s5wcim8d77wbjlmcm6g2-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/nlfrmybdlhpdcfr2n9nn33hnhjml6mj0-nixos-test-driver-dovecot.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/65a0pqm73czada5lx1j0fy4bc6k2ynra-vm-test-run-dovecot.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/65a0pqm73czada5lx1j0fy4bc6k2ynra-vm-test-run-dovecot.drv’ failed
```

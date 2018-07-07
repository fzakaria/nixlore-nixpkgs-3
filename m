From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 0.113 -> 0.115
Date: Sat, 07 Jul 2018 04:05:17 +0000
Message-ID: <43127.c403186767@nixpkgs.nixlore.dev>
In-Reply-To: <43127@nixpkgs.nixlore.dev>
References: <43127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43127#issuecomment-403186767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43127&attempt_id=81afc3b7-1153-423a-a658-1395611e3836)

Attempted: tests.udisks2

Partial log (click to expand)
```
building '/nix/store/n7gr6dsmljz03ij3d5yds6rghg52vnq9-xlock.pam.drv'...
building '/nix/store/slnkc9pvwvbi0v3y5jza423fsgl734rv-xscreensaver.pam.drv'...
cannot build derivation '/nix/store/sapb5p3fawabim7ynwwdfny22171m8kr-etc.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2yqxyf5r68nfsgs1yggnk6hi0nzynkb7-nixos-system-machine-18.09.git.7bfb85d.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3wk3kdb3567hjr0s24ky15i1gi8n6g89-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nsa6sim9whwzdfhisrh7pg8vcx8p1k7z-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5fzlvq3pnv47g9fz649j1klg8h126krr-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2alahawp4izb49g081vf40615dc9drx6-nixos-test-driver-udisks2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pqpvphpwywmxmddqn64f2sg12ap58yjl-vm-test-run-udisks2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pqpvphpwywmxmddqn64f2sg12ap58yjl-vm-test-run-udisks2.drv' failed
```

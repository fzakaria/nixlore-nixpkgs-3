From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: unpin ghc (use 8.4.x) version
Date: Sat, 15 Sep 2018 18:06:27 +0000
Message-ID: <46707.c421609190@nixpkgs.nixlore.dev>
In-Reply-To: <46707@nixpkgs.nixlore.dev>
References: <46707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46707#issuecomment-421609190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46707&attempt_id=ed5a2046-102e-48ab-ae4a-fc34b3cc6561)

Attempted: tests.hydra

Partial log (click to expand)
```
building '/nix/store/l35k44qwp7l75x7r9s1qlz58s6pbhns1-system-units.drv'...
cannot build derivation '/nix/store/c9vd1jb5l2axpjfjw8v544xhzh84cmys-etc.drv': 1 dependencies couldn't be built
building '/nix/store/l9basnwbxwqxa9lzlk30qgi41pfxgmyb-users-groups.json.drv'...
cannot build derivation '/nix/store/8a567p71zspa81zm0xygg5vy475nssl6-nixos-system-machine-19.03.git.0fe0f48.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/a38bwpq28jsyxr0jy4cirkl1835i0g18-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dh088vhxjjx3m6cnizymxxrdqas1l1fs-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hmgz7c41vmj4b946ds02rk458sjq8480-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9snxpaigsn7cshv5nlrk881fyh0yi97r-nixos-test-driver-hydra-init-localdb.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/886liasy1kfdh538pbx17hm813wh05dl-vm-test-run-hydra-init-localdb.drv': 1 dependencies couldn't be built
error: build of '/nix/store/886liasy1kfdh538pbx17hm813wh05dl-vm-test-run-hydra-init-localdb.drv' failed
```

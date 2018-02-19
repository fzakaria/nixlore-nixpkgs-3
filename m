From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Mon, 19 Feb 2018 21:22:40 +0000
Message-ID: <35194.c366805751@nixpkgs.nixlore.dev>
In-Reply-To: <35194@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#issuecomment-366805751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35194&attempt_id=caa591da-aebc-4070-af6a-207333a226ab)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/lc55k2h2fknq229aa38qrdg4iz1y185g-system-units.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/b44zpmfmhx20b6yxc9rfwxyiagmjz0j5-user-units.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/r8x5hpbxn8y0bvisrlkswzcmn0b5d95y-etc.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/1nv2z628m51indnpbrlzllw3gr10pswk-nixos-system-one--18.03.git.1f5d266.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/2j82h6w3fk414rdfk3dlg1m70gvlfj42-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/idh7sj5k2dx4idwx8x8dzn910d279jwr-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/6k32nzn6h42899zsckmhrvfdnh9xl53l-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/3kqm0gpbd2cvmh5b40jbwi4h2hvnk10i-nixos-test-driver-rabbitmq.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zn467zwhcn57lk45fij1561b5a5rgnip-vm-test-run-rabbitmq.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/zn467zwhcn57lk45fij1561b5a5rgnip-vm-test-run-rabbitmq.drv’ failed
```

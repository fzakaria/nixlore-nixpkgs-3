From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme module: update for simp_le v0.8
Date: Sat, 24 Mar 2018 16:46:17 +0000
Message-ID: <37733.c375906917@nixpkgs.nixlore.dev>
In-Reply-To: <37733@nixpkgs.nixlore.dev>
References: <37733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37733#issuecomment-375906917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37733&attempt_id=437542b5-4be4-48be-a61f-2747aebdc045)

Attempted: tests.acme

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/6vi9vq0q7zibikzibr9nparh55s6gl00-nixos-vm.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/0fk02zgf3dxxfpxvqsha0llrfz1ahz77-nixos-system-webserver-18.09.git.527e97f’
building path(s) ‘/nix/store/39764nwhx9lrlswwi41f22aalxapwhaf-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/h5h05qyfv4q18s2arkqmdbzgqgp7iqp0-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/fisdcq55lyprxz5zqjdy3bgs96in8nwa-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xwm6i10xlbafyq39xkxms1gn2xx1svxj-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wkv1v54j1vgdvpsmccj0a2fvhnrjj2x7-nixos-test-driver-acme.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/vsn70ll3bka8j8i24gv2f0hzcbf3m0mj-vm-test-run-acme.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/vsn70ll3bka8j8i24gv2f0hzcbf3m0mj-vm-test-run-acme.drv’ failed
```

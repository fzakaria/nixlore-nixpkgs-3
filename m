From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgtap: 0.98.0 -> 0.99.0
Date: Sun, 23 Sep 2018 13:08:48 +0000
Message-ID: <46980.c423815380@nixpkgs.nixlore.dev>
In-Reply-To: <46980@nixpkgs.nixlore.dev>
References: <46980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46980#issuecomment-423815380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46980&attempt_id=301ec1b7-8c16-49e8-9602-0f090e74e49f)

Attempted: tests.pgjwt

Partial log (click to expand)
```
cannot build derivation '/nix/store/20vplwsdrkz5dbsspyl14g01m6yrsqbj-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/991y23jvs92cwwmkgzbmc7sqvlw4r6wr-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r5i8wrm2yzn5irk8n2br1l5zlvvzpjvg-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9mri5s5c52jxh32hvdmp50san6k921vs-nixos-system-master-19.03.git.1adeccf.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/k3hvfyhxh4qx0l8ys3xyj8fa2hhaj499-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d4mrhzq7pgkvyvn4mbr1ndmx8mp43dm1-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/glfc7581fxix4z62cxxhp5557wc2mzzs-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b487ncwyznj5vij7xq6a50jzwqhprcbr-nixos-test-driver-pgjwt.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l7dfia0r1kgbg66hcwqjzgm737crwncg-vm-test-run-pgjwt.drv': 1 dependencies couldn't be built
error: build of '/nix/store/l7dfia0r1kgbg66hcwqjzgm737crwncg-vm-test-run-pgjwt.drv' failed
```

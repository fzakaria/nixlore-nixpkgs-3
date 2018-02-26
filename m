From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: 3.1.6 -> 3.3.1
Date: Mon, 26 Feb 2018 09:31:32 +0000
Message-ID: <35635.c368440236@nixpkgs.nixlore.dev>
In-Reply-To: <35635@nixpkgs.nixlore.dev>
References: <35635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35635#issuecomment-368440236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35635&attempt_id=4b83631d-6758-4722-a2fc-19419ab08ca5)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/jj8wj0imjjf2jigjw34jylp819v5wnas-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/mba3mnc9ma5xaxgqsglvrkynralkzbvh-stage-1-init.sh.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/30nmr2r0dwkrh2h3bavs3w5wy3frf3rj-initrd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/qxssv7sz9p0cdlcl6w6hgr7qw81jgiz3-nixos-system-node-18.03.git.1c61f49.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/647zy12kh2hbkqj1qhklnczwvz98dsrg-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xg3ss0m1is9l00jpfx7mrgs80ga1s5l7-run-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/wgzmcgmmk4pqkffv44cfs5h2l6aasj88-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/aydp1j3an8dzdc15f5km22mpbxxbn13p-nixos-test-driver-etcd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/bhzpkxjs1v041djgc58pldz6niybcdkh-vm-test-run-etcd.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/bhzpkxjs1v041djgc58pldz6niybcdkh-vm-test-run-etcd.drv’ failed
```

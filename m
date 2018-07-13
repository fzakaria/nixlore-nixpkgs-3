From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.44.2 -> 1.44.3
Date: Fri, 13 Jul 2018 17:02:06 +0000
Message-ID: <43486.c404893211@nixpkgs.nixlore.dev>
In-Reply-To: <43486@nixpkgs.nixlore.dev>
References: <43486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43486#issuecomment-404893211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43486&attempt_id=bd1fac74-6b5a-42bf-a2ea-7e1589a1bb60)

Attempted: tests.nfs3, tests.nfs4

Partial log (click to expand)
```
cannot build derivation '/nix/store/5y2fz60mxr3zhv7fiiz9m2igcw5s3552-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8diz0vdlzsfjkavf9bw5qs7jfvm794f9-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qm4zryv1zyz3w6n1gmwnfagdxy2amfkn-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xqbhvvwdmrryval2lfs1v2d7lwjv03w6-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y4wvra91xhaxzgl1vqs5jcjlcvw8fyi7-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/36flfxpcqxn3a7w0pc1jn09d83pbfkxw-nixos-test-driver-nfs.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9vqrllckg66gv3lzjvdnlbq13z9pbsir-nixos-test-driver-nfs.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/d3g3wcc5h1an0wml4ldjjxgizx5h0lbl-vm-test-run-nfs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p33l3301x2dg2h7av4ifh9vhv6bqny41-vm-test-run-nfs.drv': 1 dependencies couldn't be built
error: build of '/nix/store/d3g3wcc5h1an0wml4ldjjxgizx5h0lbl-vm-test-run-nfs.drv', '/nix/store/p33l3301x2dg2h7av4ifh9vhv6bqny41-vm-test-run-nfs.drv' failed
```

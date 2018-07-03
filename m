From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/zfs: backport import and encryption handling improvements
Date: Tue, 03 Jul 2018 16:08:08 +0000
Message-ID: <42920.c402210367@nixpkgs.nixlore.dev>
In-Reply-To: <42920@nixpkgs.nixlore.dev>
References: <42920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42920#issuecomment-402210367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42920&attempt_id=92c11756-94d9-47b4-91ac-c6f0c0b04870)

Attempted: tests.installer.zfsroot

Partial log (click to expand)
```
building '/nix/store/h1hi97jk1qxdy3krhmxm9zxvprx9iq5z-system-units.drv'...
cannot build derivation '/nix/store/4b293zx4aw6npmqa4whp0v4rsrisbff4-etc.drv': 1 dependencies couldn't be built
building '/nix/store/lc118i24ssgmps8nylrwchg9v321lwsw-users-groups.json.drv'...
cannot build derivation '/nix/store/8fayzs89ghkjwbkiqz26dbrgl4mf1b8z-nixos-system-machine-18.03.git.158103d.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/2n1lvv4v4a903rkfyfcj1d1yi3svc3n0-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xxlxpfdjvfl38aglc0jl0b9gw4bfbybj-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rgbwhdnwb671x5b995f2w5qcvmgsgxlg-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jzrxlcbvs06rmvpkzz94i1alfc3aar1y-nixos-test-driver-installer-zfs-root.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x1466c771ad31kvgfqbc7h9b9k2fph2l-vm-test-run-installer-zfs-root.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x1466c771ad31kvgfqbc7h9b9k2fph2l-vm-test-run-installer-zfs-root.drv' failed
```

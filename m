From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: disable ocr tests
Date: Sun, 28 Oct 2018 23:06:32 +0000
Message-ID: <49355.c433751057@nixpkgs.nixlore.dev>
In-Reply-To: <49355@nixpkgs.nixlore.dev>
References: <49355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49355#issuecomment-433751057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49355&attempt_id=07542017-ee8b-445c-b238-5dfaabadf6fe)

Attempted: tests.plasma5

Partial log (click to expand)
```
cannot build derivation '/nix/store/ccnvnr352x58n2f8f65dk26523prijfm-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fdf71z8xsd55jw14gmn08dy7inydxmyi-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aa86pqpsvyax9hfadakc94sdr5zzfsbx-etc.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/9zcqpgyk4ms6lxnz4b5i2mbi8wyba2b5-nixos-system-machine-19.03.git.6749031.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/73kkxxx764zc7f51kx8qmbd1w3dvgcff-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6df3qfszcpimy1vk5l89iycv5nd72xqf-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q7mxwmb66jymr5i18m66vfq5fq1iz4p2-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vdnkmhkjgwjjgh609kfc8qk2pagrzihz-nixos-test-driver-plasma5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6i82y6v6ylkvdhfns34iy0j3gvxj4iq0-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6i82y6v6ylkvdhfns34iy0j3gvxj4iq0-vm-test-run-plasma5.drv' failed
```

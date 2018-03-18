From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.26.0 -> 0.26.1
Date: Sun, 18 Mar 2018 12:21:35 +0000
Message-ID: <37159.c373994188@nixpkgs.nixlore.dev>
In-Reply-To: <37159@nixpkgs.nixlore.dev>
References: <37159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37159#issuecomment-373994188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37159&attempt_id=e212a128-409b-41c4-a5bb-ba83f73bff9e)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
cannot build derivation '/nix/store/1gl9qr3bb118p80z32n3vn8ay0hbsa3b-nixos-system-server_sqlite-18.09.git.9e16586.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7ghi4q81j8pv2k0sfs0fqq20waavkm1n-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/snqv7fbs37z60ahcy6bz02d3ixxlvjmh-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m1dhg16nb2wds8srgjfhmlsr26p3fgyz-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zzxvl0g0cc80jmgsjsljvxdgsm0n783y-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7g9g1dbnps0n3mc7y40jpidb6c5aii1j-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y93mxsylnffn07k4ba5a42h4csh0f5yg-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/17l9gmcmkw427y75i8nbc0i81ja81ivi-nixos-test-driver-matrix-synapse.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dgsh5858mpia148al630laxpb81yin9z-vm-test-run-matrix-synapse.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/dgsh5858mpia148al630laxpb81yin9z-vm-test-run-matrix-synapse.drv' failed
```

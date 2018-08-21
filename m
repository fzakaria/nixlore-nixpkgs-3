From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] couchdb2: 2.1.2 -> 2.2.0
Date: Tue, 21 Aug 2018 18:34:02 +0000
Message-ID: <45246.c414777417@nixpkgs.nixlore.dev>
In-Reply-To: <45246@nixpkgs.nixlore.dev>
References: <45246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45246#issuecomment-414777417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45246&attempt_id=1c41b3bf-5c54-4975-8a03-51e23123cc75)

Attempted: tests.couchdb

Partial log (click to expand)
```
cannot build derivation '/nix/store/a1mwrkqasrqhlish7fvhnlx74vv71gli-nixos-system-couchdb2-18.09.git.af30ea9.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0cn5lw98ii03njdzyxdi9q56fc26z34c-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w09582p6mciw9f2fdr43gq16lgqnlcr0-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nfsr0f7rycgrv2vk1nysh310zb0aa6hr-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zd0c2yx4cpnxcqpqdyaxk0mbmysbdip8-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6fw3r7qnz5grgz3mbsksm0z46a8g319l-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xlmsfaqcwnj64nq51dnn5ib8hf3jibgj-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zqd4aycrksm7n48s82cd0pxyshlrmghx-nixos-test-driver-couchdb.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9pc6xp7xia77wmcbaihxy8n0mr09wwvn-vm-test-run-couchdb.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9pc6xp7xia77wmcbaihxy8n0mr09wwvn-vm-test-run-couchdb.drv' failed
```

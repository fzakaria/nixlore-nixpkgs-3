From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.7 -> 1.5.8
Date: Tue, 27 Feb 2018 11:14:02 +0000
Message-ID: <35762.c368839620@nixpkgs.nixlore.dev>
In-Reply-To: <35762@nixpkgs.nixlore.dev>
References: <35762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35762#issuecomment-368839620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35762&attempt_id=940ee0c8-3caf-4933-af12-edc5dc0ed8d0)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/s5aizwn66yhyibxfh3d12xpd84z27lwi-openssl-1.0.2n.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/alblxqa7q6qjb1d7a4bqwhc8j3akzyz4-libkrb5-1.15.2.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/fnpcab60r0xdr7xwrpljyzpxvjz1zq6l-libssh2-1.8.0.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/bqbvihsg679f5hpzhxm5nhcvlbadyi2k-nghttp2-1.24.0.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/7sv2rl7j3zmvp88kal2s58vjwzg1wi32-readline-6.3p08.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/mw4xi7qa96dl9fh0gi1rkpxa1b6vinx1-curl-7.58.0.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/k6v2ql9l21dl51ny31ii78qhpbyn3dbj-python-2.7.14.drv’: 10 dependencies couldn't be built
cannot build derivation ‘/nix/store/m7mr377sisyncgbfx8dmm7h9a19q7c85-libevdev-1.5.8.tar.xz.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/h38r8x94nbphkfln0c8f54bxr3pn08id-libevdev-1.5.8.drv’: 4 dependencies couldn't be built
error: build of ‘/nix/store/h38r8x94nbphkfln0c8f54bxr3pn08id-libevdev-1.5.8.drv’ failed
```

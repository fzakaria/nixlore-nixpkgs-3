From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 2.7 -> 2.7.1
Date: Thu, 28 Jun 2018 13:21:56 +0000
Message-ID: <42726.c401032449@nixpkgs.nixlore.dev>
In-Reply-To: <42726@nixpkgs.nixlore.dev>
References: <42726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42726#issuecomment-401032449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42726&attempt_id=6a49900f-a795-4675-9e77-fbfb5723ca3d)

Attempted: bison

Partial log (click to expand)
```
cannot build derivation '/nix/store/5aah4m5bgssrxwd0cnry6gv2yh0zbs9y-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/lck73yw0masc7zsfz9nyx2nvy6l3ihwy-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ws8jwdl0pxzaljihdkl8n7i17pjnf04b-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/w3kwm1y73bm1w92l2vk73wmihjd8v2n2-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/1nvrqf6nfligl10fnhrpc6szi9iaj167-clang-wrapper-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/7jmd65sczcd3g5rhj06vjscwxwy8zc9l-stdenv-darwin.drv': 36 dependencies couldn't be built
cannot build derivation '/nix/store/8ih3hj8p17w3lprvs0j344q2sdk82w0n-gnum4-1.4.18.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6p1nszmdm8an5xyfvnwyzsrws8p5r3s6-perl-5.24.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hsgz3ybqv5x1bd888cfj6dk79mn68n2k-bison-3.0.5.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hsgz3ybqv5x1bd888cfj6dk79mn68n2k-bison-3.0.5.drv' failed
```

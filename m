From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.19.8 -> 0.19.8.1
Date: Fri, 09 Mar 2018 17:03:03 +0000
Message-ID: <36530.c371874938@nixpkgs.nixlore.dev>
In-Reply-To: <36530@nixpkgs.nixlore.dev>
References: <36530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36530#issuecomment-371874938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36530&attempt_id=6c2c9e5c-06a9-4ba5-9e67-63e265aee609)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/l6j9vh5r7ms9lh8ivw36ipg6bf0md6rb-lzip-1.20.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/rlsvls2g8sdczdsybiqhfqi5dbn97f52-binutils-wrapper-2.28.1.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/qamk4wqnxb2cl8n4kjx33s5hs9xi1jad-diffutils-3.6.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/kjnimjfw3mnp9qp41dixvin7jl7ykp0i-ed-1.14.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/wd7kqj1bh5xvdrhpjknsg7579jcwgjz8-findutils-4.6.0.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/vfr12fgrm4iaimp9sm1s6qa6sjpr7dmz-gcc-wrapper-7.3.0.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/2ma6fn9snlrrhcd9qz8jqy92vafvdnpi-patch-2.7.6.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/cr2krkgwnz90kz6gan70lcfamzm4pph1-stdenv-linux.drv’: 23 dependencies couldn't be built
cannot build derivation ‘/nix/store/k5gyimva1gvm631zximfyy5rbbh26l42-gettext-0.19.8.1.drv’: 3 dependencies couldn't be built
error: build of ‘/nix/store/k5gyimva1gvm631zximfyy5rbbh26l42-gettext-0.19.8.1.drv’ failed
```

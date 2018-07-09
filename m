From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 0.113 -> 0.115
Date: Mon, 09 Jul 2018 01:02:36 +0000
Message-ID: <43127.c403332377@nixpkgs.nixlore.dev>
In-Reply-To: <43127@nixpkgs.nixlore.dev>
References: <43127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43127#issuecomment-403332377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43127&attempt_id=14fff706-c35a-46a6-a4f8-69a57cbed480)

Attempted: polkit

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6m9jpa3zqps7jwxdw6h4dz5yz1fv2ri0-texlive-bin-2017-doc
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6m9jpa3zqps7jwxdw6h4dz5yz1fv2ri0-texlive-bin-2017-doc
checking for references to /build in /nix/store/6m9jpa3zqps7jwxdw6h4dz5yz1fv2ri0-texlive-bin-2017-doc...
cannot build derivation '/nix/store/g52kqw2nmfw4spl16x4vyg2xbik5hnv5-texlive-core-big.bin-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fgb5gqvbffv0654g6qvf7wc6r8vkcyb3-texlive-combined-2017.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3icckbj421bfk3jyvvdvmlfqazfc97g6-dblatex-0.3.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mmn0wk7i1nd4gm1p1ppk7ai9avdbn917-gtk-doc-1.28.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/453kxszqgyvxzhc84g76facv4x5h748c-polkit-0.114.drv': 2 dependencies couldn't be built
error: build of '/nix/store/453kxszqgyvxzhc84g76facv4x5h748c-polkit-0.114.drv' failed
```

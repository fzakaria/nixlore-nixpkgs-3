From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 0.113 -> 0.115
Date: Fri, 03 Aug 2018 00:30:01 +0000
Message-ID: <43127.c410107874@nixpkgs.nixlore.dev>
In-Reply-To: <43127@nixpkgs.nixlore.dev>
References: <43127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43127#issuecomment-410107874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43127&attempt_id=63ff8135-206c-43fd-a6f7-566a0585824a)

Attempted: polkit

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fxmzb85bhpyl8r6wzk2frjdpj8n6csma-texlive-bin-2017-doc
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fxmzb85bhpyl8r6wzk2frjdpj8n6csma-texlive-bin-2017-doc
checking for references to /build in /nix/store/fxmzb85bhpyl8r6wzk2frjdpj8n6csma-texlive-bin-2017-doc...
cannot build derivation '/nix/store/nrrjskmbri3lrd2k866sxd9f473cpkmx-texlive-core-big.bin-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/g0kwzk8f04wvjd1wavkiwbsdnk6y024k-texlive-combined-2017.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h0k2kl4n0wn717xg4b2r0k9859wlybhy-dblatex-0.3.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3j9mi9cdsg1yjbmvyh4fgmlmqvw6jwbn-gtk-doc-1.28.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ckq208fb20fx65v7vv0gd6zlipq1gq85-polkit-0.115.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ckq208fb20fx65v7vv0gd6zlipq1gq85-polkit-0.115.drv' failed
```

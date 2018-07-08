From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 0.113 -> 0.115
Date: Sun, 08 Jul 2018 22:59:56 +0000
Message-ID: <43127.c403323987@nixpkgs.nixlore.dev>
In-Reply-To: <43127@nixpkgs.nixlore.dev>
References: <43127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43127#issuecomment-403323987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43127&attempt_id=c57caa36-c016-4ea0-8032-4c071617e6db)

Attempted: polkit

Partial log (click to expand)
```
cannot build derivation '/nix/store/rkfmznq4cdh14fkjsr7x56d11dr0s85n-absolute_gir_path.patch.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7a24jlkp6y96b35xx6gwvv5gacx7zpk2-harfbuzz-1.8.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/4fryw32zyyl7jy2hwnbg4azp3jiaz9li-gobject-introspection-1.56.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/0bvl2nbvfzxj60ybn3650bz1bphpy925-harfbuzz-icu-1.8.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/7999sj9ngq4521p8iv8gslv39cicj5g7-texlive-core-big.bin-2017.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/mwvhcqbxr4klhgvs4ml726q6ill5ihvk-texlive-combined-2017.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/a190ra5qhvxc1kpz77mw2g84h5spnvwy-dblatex-0.3.10.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/5b3jfz15signliyhl58l3g2rnf1vgdly-gtk-doc-1.28.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/slrax5z0ic70jk3d05m2ikq9s1ng9jil-polkit-0.114.drv': 18 dependencies couldn't be built
error: build of '/nix/store/slrax5z0ic70jk3d05m2ikq9s1ng9jil-polkit-0.114.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for SSL in ocamlPackage.conduit.
Date: Tue, 15 May 2018 15:18:00 +0000
Message-ID: <40552.c389205620@nixpkgs.nixlore.dev>
In-Reply-To: <40552@nixpkgs.nixlore.dev>
References: <40552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40552#issuecomment-389205620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40552&attempt_id=c3406e59-4b5f-4e89-b6ae-08f06ec690ac)

Attempted: ocamlPackages.cohttp-lwt-unix

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/31xwv50p86911zmdcxhrjq3df1di633l-ocaml4.06.1-stringext-1.4.3
checking for references to /build in /nix/store/31xwv50p86911zmdcxhrjq3df1di633l-ocaml4.06.1-stringext-1.4.3...
cannot build derivation '/nix/store/d4yb3d2z3ncqqr0dvbp4amdbm4nmishk-ocaml4.06.1-uri-1.9.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ihxcprkxggglvzms8d31ni1vvaq9qkan-ocaml4.06.1-cohttp-1.0.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/5csp04bk82zd1llvz2by3dxy4q5ahz53-ocaml4.06.1-conduit-1.0.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/jxc2m7d5sbhrbf3q13x93bkdnz0r42km-ocaml4.06.1-cohttp-lwt-1.0.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/6d1byrn8n0a2hyacfr2qfnywyx5wqa67-ocaml4.06.1-conduit-lwt-1.0.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/grb8r4pmb7cir68qwq2m0xcn2mfmphcx-ocaml4.06.1-conduit-lwt-unix-1.0.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/xqgr1nlyh6v1rfv9fpk3q3py3i76v5pi-ocaml4.06.1-cohttp-lwt-unix-1.0.2.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xqgr1nlyh6v1rfv9fpk3q3py3i76v5pi-ocaml4.06.1-cohttp-lwt-unix-1.0.2.drv' failed
```

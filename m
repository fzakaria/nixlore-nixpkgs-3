From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.git: 1.11.4 -> 1.11.5
Date: Fri, 04 May 2018 14:03:01 +0000
Message-ID: <39961.c386611255@nixpkgs.nixlore.dev>
In-Reply-To: <39961@nixpkgs.nixlore.dev>
References: <39961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39961#issuecomment-386611255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39961&attempt_id=828cc3ad-2b56-4128-948a-37024cd3dce2)

Attempted: ocamlPackages.git-unix

Partial log (click to expand)
```
cannot build derivation '/nix/store/wyv8ih5yi9p1j509abk0hncr2j0jzpgh-ocaml4.05.0-git-1.11.5.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/ars847rgr9qpvmswd4ci0dk2gsz0xqbm-ocaml4.05.0-x509-0.6.1.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/48p2wnqdqx20hzqzz6ghzg963cyn0zkr-ocaml4.05.0-cohttp-lwt-1.0.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/rfyczwnf69n3nbslvymifzwcphiyv5qb-ocaml4.05.0-conduit-lwt-1.0.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/4vvnjv6fl8ka1nzhsa7m59rgfsfcs90n-ocaml4.05.0-tls-0.9.0.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/80frinlhf0kcsvz3j6992mvh15y7k17b-ocaml4.05.0-conduit-lwt-unix-1.0.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/m4fy39fxd146qg6z9796n8ifi6x48j58-ocaml4.05.0-git-http-1.11.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/9gpygs14ja1d2nigsyaix49gf7pl554i-ocaml4.05.0-cohttp-lwt-unix-1.0.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/qcbmhpqa1x4hd1yicgdfng6grfrqiaf8-ocaml4.05.0-git-unix-1.11.5.drv': 9 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qcbmhpqa1x4hd1yicgdfng6grfrqiaf8-ocaml4.05.0-git-unix-1.11.5.drv' failed
```

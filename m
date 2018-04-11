From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.js_of_ocaml-tyxml: init at 3.1.0
Date: Wed, 11 Apr 2018 19:36:06 +0000
Message-ID: <38792.c380570760@nixpkgs.nixlore.dev>
In-Reply-To: <38792@nixpkgs.nixlore.dev>
References: <38792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38792#issuecomment-380570760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38792&attempt_id=0b4b17fc-8660-4ee5-9a10-02302bd7edb1)

Attempted: ocamlPackages.js_of_ocaml-tyxml

Partial log (click to expand)
```
cannot build derivation '/nix/store/iq1ibing1scpfsaw7j2zh92whslk9b4f-js_of_ocaml-compiler-3.1.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/wwdj1k33qhfr9xx67c8zdmwp7lsn58ak-ocaml4.05.0-lwt-3.3.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/nbwsi8sqpjn44pfm4skh2m7cmyv2d05d-ocaml4.05.0-reactiveData-0.2.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/f2plwch9wpsji8v1fj003y861i7jl2r4-ocaml4.05.0-uutf-1.0.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/h32vrfmam1dak3iy5qsq8lhn4qskkcih-js_of_ocaml-3.1.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/0zf3qp344vh50dxnx4500x9aj49yxw8w-ocaml4.05.0-markup-0.7.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ka1h5fjwx8591kmr5ck5ivh6r73n6wa6-js_of_ocaml-ppx-3.1.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/fyn6hvfkmbjy774a7i346in87b6fa2m5-ocaml4.05.0-tyxml-4.2.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/j5ayf33kykaibyzqkw1kfw5vy463dlsv-js_of_ocaml-tyxml-3.1.0.drv': 10 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/j5ayf33kykaibyzqkw1kfw5vy463dlsv-js_of_ocaml-tyxml-3.1.0.drv' failed
```

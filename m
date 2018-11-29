From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opam-file-format: 2.0.0-rc2 -> 2.0.0
Date: Thu, 29 Nov 2018 13:18:22 +0000
Message-ID: <50673.c442830259@nixpkgs.nixlore.dev>
In-Reply-To: <50673@nixpkgs.nixlore.dev>
References: <50673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50673#issuecomment-442830259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50673&attempt_id=4f2b67f2-fde8-4cc0-b6df-fc4b8a20ec85)

Attempted: ocamlPackages.opam-file-format

Partial log (click to expand)
```
    src/META \
  /nix/store/fii9n50762d9y4wjx38hs94k3nhxi9cp-ocaml4.06.1-opam-file-format-2.0.0/lib/ocaml/4.06.1/site-lib//opam-file-format/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fii9n50762d9y4wjx38hs94k3nhxi9cp-ocaml4.06.1-opam-file-format-2.0.0
shrinking /nix/store/fii9n50762d9y4wjx38hs94k3nhxi9cp-ocaml4.06.1-opam-file-format-2.0.0/lib/ocaml/4.06.1/site-lib/opam-file-format/opam-file-format.cmxs
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fii9n50762d9y4wjx38hs94k3nhxi9cp-ocaml4.06.1-opam-file-format-2.0.0/lib
patching script interpreter paths in /nix/store/fii9n50762d9y4wjx38hs94k3nhxi9cp-ocaml4.06.1-opam-file-format-2.0.0
checking for references to /build in /nix/store/fii9n50762d9y4wjx38hs94k3nhxi9cp-ocaml4.06.1-opam-file-format-2.0.0...
/nix/store/fii9n50762d9y4wjx38hs94k3nhxi9cp-ocaml4.06.1-opam-file-format-2.0.0
```

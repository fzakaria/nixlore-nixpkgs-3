From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cppo: 1.5.0 -> 1.6.4
Date: Sun, 24 Jun 2018 22:46:00 +0000
Message-ID: <42342.c399794443@nixpkgs.nixlore.dev>
In-Reply-To: <42342@nixpkgs.nixlore.dev>
References: <42342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42342#issuecomment-399794443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42342&attempt_id=f820d481-225c-48a5-8481-1fa4b9bb2778)

Attempted: ocamlPackages.cppo

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/7n0ikxqm8lwam067phqj9lasx4g108fq-cppo-1.6.4/doc to /nix/store/7n0ikxqm8lwam067phqj9lasx4g108fq-cppo-1.6.4/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/7n0ikxqm8lwam067phqj9lasx4g108fq-cppo-1.6.4
shrinking /nix/store/7n0ikxqm8lwam067phqj9lasx4g108fq-cppo-1.6.4/bin/cppo
shrinking /nix/store/7n0ikxqm8lwam067phqj9lasx4g108fq-cppo-1.6.4/lib/ocaml/4.05.0/site-lib/cppo_ocamlbuild/cppo_ocamlbuild.cmxs
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7n0ikxqm8lwam067phqj9lasx4g108fq-cppo-1.6.4/lib  /nix/store/7n0ikxqm8lwam067phqj9lasx4g108fq-cppo-1.6.4/bin
patching script interpreter paths in /nix/store/7n0ikxqm8lwam067phqj9lasx4g108fq-cppo-1.6.4
checking for references to /build in /nix/store/7n0ikxqm8lwam067phqj9lasx4g108fq-cppo-1.6.4...
/nix/store/7n0ikxqm8lwam067phqj9lasx4g108fq-cppo-1.6.4
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlformat: init at 0.8
Date: Tue, 23 Oct 2018 14:22:29 +0000
Message-ID: <48823.c432267603@nixpkgs.nixlore.dev>
In-Reply-To: <48823@nixpkgs.nixlore.dev>
References: <48823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48823#issuecomment-432267603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48823&attempt_id=0fc87bea-844c-4e19-8dd1-36390f70579c)

Attempted: ocamlformat

Partial log (click to expand)
```
installing
Processing file ocamlformat.install as ocamlformat.
post-installation fixup
moving /nix/store/apc9v3vxyxa2x8397xjg2l9199nf9f1b-ocamlformat-0.8/man to /nix/store/apc9v3vxyxa2x8397xjg2l9199nf9f1b-ocamlformat-0.8/share/man
moving /nix/store/apc9v3vxyxa2x8397xjg2l9199nf9f1b-ocamlformat-0.8/doc to /nix/store/apc9v3vxyxa2x8397xjg2l9199nf9f1b-ocamlformat-0.8/share/doc
gzipping man pages under /nix/store/apc9v3vxyxa2x8397xjg2l9199nf9f1b-ocamlformat-0.8/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/apc9v3vxyxa2x8397xjg2l9199nf9f1b-ocamlformat-0.8/lib  /nix/store/apc9v3vxyxa2x8397xjg2l9199nf9f1b-ocamlformat-0.8/bin
patching script interpreter paths in /nix/store/apc9v3vxyxa2x8397xjg2l9199nf9f1b-ocamlformat-0.8
/nix/store/apc9v3vxyxa2x8397xjg2l9199nf9f1b-ocamlformat-0.8
```

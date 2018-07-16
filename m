From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-4.07: 4.07.0+rc1 -> 4.07.0
Date: Mon, 16 Jul 2018 19:12:14 +0000
Message-ID: <43635.c405349888@nixpkgs.nixlore.dev>
In-Reply-To: <43635@nixpkgs.nixlore.dev>
References: <43635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43635#issuecomment-405349888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43635&attempt_id=eca0919e-17f4-42a1-9419-bab54b2e1cee)

Attempted: ocaml-ng.ocamlPackages_latest.ocaml

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-ocaml-4.07.0.drv-0/ocaml-4.07.0/tools'
if test -f ocamlopt.opt -a -f flexdll/flexlink.opt ; then \
  install -m u=rwx,g=rwx,o=rx \
    flexdll/flexlink.opt "/nix/store/z9280ya68aj6c4xmrd0lf2fjr3bm0fk9-ocaml-4.07.0/bin/flexlink" ; \
fi
post-installation fixup
moving /nix/store/z9280ya68aj6c4xmrd0lf2fjr3bm0fk9-ocaml-4.07.0/man to /nix/store/z9280ya68aj6c4xmrd0lf2fjr3bm0fk9-ocaml-4.07.0/share/man
gzipping man pages under /nix/store/z9280ya68aj6c4xmrd0lf2fjr3bm0fk9-ocaml-4.07.0/share/man/
patching script interpreter paths in /nix/store/z9280ya68aj6c4xmrd0lf2fjr3bm0fk9-ocaml-4.07.0
/nix/store/z9280ya68aj6c4xmrd0lf2fjr3bm0fk9-ocaml-4.07.0
```

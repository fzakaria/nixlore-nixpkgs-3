From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.vg: 0.9.0 -> 0.9.1
Date: Thu, 25 Oct 2018 06:07:29 +0000
Message-ID: <49091.c432926203@nixpkgs.nixlore.dev>
In-Reply-To: <49091@nixpkgs.nixlore.dev>
References: <49091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49091#issuecomment-432926203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49091&attempt_id=ced8b2a9-ca16-472f-a5d2-763a8e3ea5f1)

Attempted: ocamlPackages.vg

Partial log (click to expand)
```
shrinking /nix/store/h7ib5zl075n4mx2zb3z271jcsagz0x8m-ocaml4.06.1-vg-0.9.1/lib/ocaml/4.06.1/site-lib/vg/vgr_htmlc.cmxs
shrinking /nix/store/h7ib5zl075n4mx2zb3z271jcsagz0x8m-ocaml4.06.1-vg-0.9.1/lib/ocaml/4.06.1/site-lib/vg/vgr_pdf.cmxs
shrinking /nix/store/h7ib5zl075n4mx2zb3z271jcsagz0x8m-ocaml4.06.1-vg-0.9.1/lib/ocaml/4.06.1/site-lib/vg/vg.cmxs
shrinking /nix/store/h7ib5zl075n4mx2zb3z271jcsagz0x8m-ocaml4.06.1-vg-0.9.1/lib/ocaml/4.06.1/site-lib/vg/vgr_svg.cmxs
shrinking /nix/store/h7ib5zl075n4mx2zb3z271jcsagz0x8m-ocaml4.06.1-vg-0.9.1/bin/vecho
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h7ib5zl075n4mx2zb3z271jcsagz0x8m-ocaml4.06.1-vg-0.9.1/lib  /nix/store/h7ib5zl075n4mx2zb3z271jcsagz0x8m-ocaml4.06.1-vg-0.9.1/bin
patching script interpreter paths in /nix/store/h7ib5zl075n4mx2zb3z271jcsagz0x8m-ocaml4.06.1-vg-0.9.1
checking for references to /build in /nix/store/h7ib5zl075n4mx2zb3z271jcsagz0x8m-ocaml4.06.1-vg-0.9.1...
/nix/store/h7ib5zl075n4mx2zb3z271jcsagz0x8m-ocaml4.06.1-vg-0.9.1
```

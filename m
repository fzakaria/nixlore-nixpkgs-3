From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: 1.3.0 -> 1.4.0
Date: Tue, 16 Oct 2018 07:52:01 +0000
Message-ID: <48540.c430137308@nixpkgs.nixlore.dev>
In-Reply-To: <48540@nixpkgs.nixlore.dev>
References: <48540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48540#issuecomment-430137308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48540&attempt_id=97e27d57-e303-4620-8788-8b58bfe67721)

Attempted: dune

Partial log (click to expand)
```
shrinking /nix/store/myjgfb9yq2zrsjzq7q7dlrac7yyq67n5-dune-1.4.0/lib/ocaml/4.06.1/site-lib/dune/_caml/dune_caml.cmxs
shrinking /nix/store/myjgfb9yq2zrsjzq7q7dlrac7yyq67n5-dune-1.4.0/lib/ocaml/4.06.1/site-lib/dune/configurator/configurator.cmxs
shrinking /nix/store/myjgfb9yq2zrsjzq7q7dlrac7yyq67n5-dune-1.4.0/bin/dune
shrinking /nix/store/myjgfb9yq2zrsjzq7q7dlrac7yyq67n5-dune-1.4.0/bin/jbuilder
gzipping man pages under /nix/store/myjgfb9yq2zrsjzq7q7dlrac7yyq67n5-dune-1.4.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/myjgfb9yq2zrsjzq7q7dlrac7yyq67n5-dune-1.4.0/lib  /nix/store/myjgfb9yq2zrsjzq7q7dlrac7yyq67n5-dune-1.4.0/bin
patching script interpreter paths in /nix/store/myjgfb9yq2zrsjzq7q7dlrac7yyq67n5-dune-1.4.0
checking for references to /build in /nix/store/myjgfb9yq2zrsjzq7q7dlrac7yyq67n5-dune-1.4.0...
/nix/store/myjgfb9yq2zrsjzq7q7dlrac7yyq67n5-dune-1.4.0
```

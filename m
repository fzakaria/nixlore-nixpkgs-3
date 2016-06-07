From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ncurses, Opam: linking issues
Date: Tue, 07 Jun 2016 09:49:21 +0000
Message-ID: <16035.c224232630@nixpkgs.nixlore.dev>
In-Reply-To: <16035@nixpkgs.nixlore.dev>
References: <16035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16035#issuecomment-224232630
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The referenced PR in `opam-repository` should fix this particular bug (compiling `ocamlfind`). But there still might be a packaging issue: running `ocamlc -custom` requires `libncurses.a`.

From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-modules: fix naming: "_" -> "-"
Date: Wed, 02 Sep 2015 08:35:28 +0000
Message-ID: <8705.c136976272@nixpkgs.nixlore.dev>
In-Reply-To: <8705@nixpkgs.nixlore.dev>
References: <8705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8705#issuecomment-136976272
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a failure. Please revert it.

The naming scheme is still random and unpredictible (`js_of_ocaml` vs. `erm-xml` vs. `ocaml_lwt` vs. `ocaml-cairo`). The naming scheme is still undocumented.

If you don’t like underscore, you should file bugs upstream: `erm_xml` is the name of the OCaml library. Bad name? maybe. But please do not change it randomly when naming the nixpkgs attribute path.

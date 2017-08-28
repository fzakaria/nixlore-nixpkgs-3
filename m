From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving: 4.1 -> 4.2
Date: Mon, 28 Aug 2017 16:38:05 +0000
Message-ID: <28636.c325405878@nixpkgs.nixlore.dev>
In-Reply-To: <28636@nixpkgs.nixlore.dev>
References: <28636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28636#issuecomment-325405878
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the compilation of `cohttp` with OCaml 4.03. See: https://github.com/ocaml-ppx/ppx_deriving/issues/147

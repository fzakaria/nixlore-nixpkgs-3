From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update default attributes to latest version available
Date: Wed, 15 May 2019 01:59:37 +0000
Message-ID: <40015.c492474715@nixpkgs.nixlore.dev>
In-Reply-To: <40015@nixpkgs.nixlore.dev>
References: <40015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40015#issuecomment-492474715
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCaml should probably be on this list. `nixpkgs.ocaml` is 4.06, as is `nixpkgs.ocamlPackages` (which is really `nixpkgs.ocaml-ng.ocamlPackages`). Maybe there's a reason for holding it back, I don't know, I'm not an OCaml programmer, but the [OCaml releases page](https://ocaml.org/releases/) doesn't indicate that 4.06 is any kind of LTS version, and the [install page](https://ocaml.org/docs/install.html) recommends 4.07.

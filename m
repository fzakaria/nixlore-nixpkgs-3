From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.ocaml=5Fgettext:_0.3.8_=E2=86=92_?= =?utf-8?q?0.4.1?=
Date: Mon, 06 Apr 2020 17:28:02 +0000
Message-ID: <84457.rc404264273@nixpkgs.nixlore.dev>
In-Reply-To: <84457.rc404248166@nixpkgs.nixlore.dev>
References: <84457@nixpkgs.nixlore.dev> <84457.rc404248166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84457#discussion_r404264273
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-gettext/stub.nix b/pkgs/development/ocaml-modules/ocaml-gettext/stub.nix
> @@ -0,0 +1,14 @@
> +{ lib, buildDunePackage, ocaml_gettext, ounit }:
> +
> +buildDunePackage rec {
> +
> +  pname = "gettext-stub";

How does it differ from the normal `gettext`? It looks identical to me.

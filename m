From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.ocaml=5Fgettext:_0.3.8_=E2=86=92_?= =?utf-8?q?0.4.1?=
Date: Mon, 06 Apr 2020 19:10:32 +0000
Message-ID: <84457.rc404325154@nixpkgs.nixlore.dev>
In-Reply-To: <84457.rc404248166@nixpkgs.nixlore.dev>
References: <84457@nixpkgs.nixlore.dev> <84457.rc404248166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84457#discussion_r404325154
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

Oh, I didn't expect the `pname` to have an impact on the build result. Sorry for the noise. I'm not familiar with ocaml, only reviewing this to speed up the progress :)

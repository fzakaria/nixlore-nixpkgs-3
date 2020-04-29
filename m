From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.x509:_0.11.0_=E2=86=92_0.11.1?=
Date: Wed, 29 Apr 2020 16:26:59 +0000
Message-ID: <86238.rc417447750@nixpkgs.nixlore.dev>
In-Reply-To: <86238.patch.657b336d7283@nixpkgs.nixlore.dev>
References: <86238@nixpkgs.nixlore.dev> <86238.patch.657b336d7283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86238#discussion_r417447750
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/x509/default.nix b/pkgs/development/ocaml-modules/x509/default.nix
> @@ -8,11 +8,11 @@ buildDunePackage rec {
>    minimumOCamlVersion = "4.07";
>  
>    pname = "x509";
> -  version = "0.11.0";
> +  version = "0.11.1";
>  
>    src = fetchurl {

Please use `fetchFromGitHub` or `fetcharchive` instead of `fetchurl` on a Github archive; see https://github.com/NixOS/nix/issues/1735#issuecomment-352082326

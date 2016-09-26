From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oasis: fix typo
Date: Mon, 26 Sep 2016 21:43:41 +0000
Message-ID: <18987.rc80580428@nixpkgs.nixlore.dev>
In-Reply-To: <18987.patch.047f105bd184@nixpkgs.nixlore.dev>
References: <18987@nixpkgs.nixlore.dev> <18987.patch.047f105bd184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18987#discussion_r80580428
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/oasis/default.nix b/pkgs/development/tools/ocaml/oasis/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation {
>    name = "ocaml-oasis-0.4.7";
>  
>    src = fetchurl {
> -    url = http://forge.ocamlcore.org/frs/download.php/1635/oasis-0.4.6.tar.gz;
> +    url = http://forge.ocamlcore.org/frs/download.php/1635/oasis-0.4.7.tar.gz;

May I suggest factoring out `version` and using it both in the `name` and `src.url`

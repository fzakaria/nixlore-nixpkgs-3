From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oasis: fix typo
Date: Mon, 26 Sep 2016 21:58:02 +0000
Message-ID: <18987.rc80582951@nixpkgs.nixlore.dev>
In-Reply-To: <18987.rc80580428@nixpkgs.nixlore.dev>
References: <18987@nixpkgs.nixlore.dev> <18987.rc80580428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18987#discussion_r80582951
X-GitHub-Login: maurer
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

I'll do that - I had stopped doing that for ocamlforge packages previously to make sure that I updated the URL field properly (since otherwise it would look like I was fetching a new package tarball, but actually be fetching the old), but obviously that didn't work.

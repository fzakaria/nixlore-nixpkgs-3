From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfsandwich: init at 0.1.7
Date: Tue, 19 Mar 2019 13:42:00 +0000
Message-ID: <57869.rc266891124@nixpkgs.nixlore.dev>
In-Reply-To: <57869.patch.4358c3d216ec@nixpkgs.nixlore.dev>
References: <57869@nixpkgs.nixlore.dev> <57869.patch.4358c3d216ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57869#discussion_r266891124
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/pdfsandwich/default.nix b/pkgs/tools/typesetting/pdfsandwich/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, ocaml, makeWrapper, fetchsvn, ghostscript, imagemagick, perl, poppler_utils, tesseract, unpaper }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.1.7";
> +  name = "pdfsandwich-${version}";

Can be changed to `pname = "pdfsandwich";`

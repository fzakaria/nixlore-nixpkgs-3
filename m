From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmousepasteblock: init at 1.0
Date: Thu, 02 Jan 2020 17:18:34 +0000
Message-ID: <76374.rc362554731@nixpkgs.nixlore.dev>
In-Reply-To: <76374.rc362503291@nixpkgs.nixlore.dev>
References: <76374@nixpkgs.nixlore.dev> <76374.rc362503291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76374#discussion_r362554731
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/xmousepasteblock/default.nix b/pkgs/tools/system/xmousepasteblock/default.nix
> @@ -0,0 +1,30 @@
> +{ xorg, stdenv, fetchgit, libev, pkgconfig }:
> +
> +stdenv.mkDerivation {
> +  name = "XMousePasteBlock-1.0";
> +  src = fetchgit {
> +    sha256 = "0vidckfp277cg2gsww8a8q5b18m10iy4ppyp2qipr89771nrcmns";
> +    url = "https://github.com/milaq/XMousePasteBlock";
> +    rev = "ef7887d75a38628b7c7990c426297beeb639b706";

I am not sure I can specify tags with fetchFromGithub

From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matcha: 2019-06-22 -> 2019-07
Date: Mon, 09 Sep 2019 06:58:32 +0000
Message-ID: <68325.rc322088020@nixpkgs.nixlore.dev>
In-Reply-To: <68325.patch.3518248b49b7@nixpkgs.nixlore.dev>
References: <68325@nixpkgs.nixlore.dev> <68325.patch.3518248b49b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68325#discussion_r322088020
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/matcha/default.nix b/pkgs/data/themes/matcha/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, fetchFromGitHub, gdk-pixbuf, librsvg, gtk-engine-murrine }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>    pname = "matcha";
> -  version = "2019-06-22";
> +  version = "2019-07";

Please use the date of the commit.

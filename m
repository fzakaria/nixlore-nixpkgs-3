From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _0x0: init at 2018-06-24
Date: Sat, 09 Mar 2019 19:44:04 +0000
Message-ID: <57135.rc264011896@nixpkgs.nixlore.dev>
In-Reply-To: <57135.rc264010417@nixpkgs.nixlore.dev>
References: <57135@nixpkgs.nixlore.dev> <57135.rc264010417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57135#discussion_r264011896
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/0x0/default.nix b/pkgs/tools/misc/0x0/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, pkgs, xsel, curl, fetchFromGitLab, makeWrapper}:
> +
> +stdenv.mkDerivation rec {
> +  name = "0x0-${version}";
> +  version = "1.0";

Thanks for the input, I've changed the version number to the date of the rev

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmousepasteblock: init at 1.0
Date: Thu, 02 Jan 2020 17:16:10 +0000
Message-ID: <76374.rc362553939@nixpkgs.nixlore.dev>
In-Reply-To: <76374.rc362503121@nixpkgs.nixlore.dev>
References: <76374@nixpkgs.nixlore.dev> <76374.rc362503121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76374#discussion_r362553939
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

Sure

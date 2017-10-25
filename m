From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astah-community: init at 7.2.0
Date: Wed, 25 Oct 2017 08:06:38 +0000
Message-ID: <30691.rc146781032@nixpkgs.nixlore.dev>
In-Reply-To: <30691.patch.ea636179f5b0@nixpkgs.nixlore.dev>
References: <30691@nixpkgs.nixlore.dev> <30691.patch.ea636179f5b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30691#discussion_r146781032
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/astah-community/default.nix b/pkgs/applications/graphics/astah-community/default.nix
> @@ -0,0 +1,66 @@
> +{ stdenv, fetchurl, makeDesktopItem, unzip, jre }:
> +
> +let
> +
> +  name = "astah-community";
> +  version = "7.2.0";
> +  postfix = "1ff236";
> +  desktopIcon = fetchurl {

Please use for both urls a concrete commit, otherwise it can change.

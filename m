From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] restya-board: 0.6 -> 0.6.7
Date: Mon, 23 Dec 2019 21:56:23 +0000
Message-ID: <74888.rc361011215@nixpkgs.nixlore.dev>
In-Reply-To: <74888.rc360889505@nixpkgs.nixlore.dev>
References: <74888@nixpkgs.nixlore.dev> <74888.rc360889505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74888#discussion_r361011215
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/restya-board/default.nix b/pkgs/servers/web-apps/restya-board/default.nix
> @@ -1,46 +1,53 @@
> -{ stdenv, fetchurl, unzip }:
> +{ stdenv, fetchurl, fetchFromGitHub, unzip }:

you are right. it is no longer needed. I removed it in the next commit.

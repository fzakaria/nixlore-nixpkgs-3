From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: use yarn2nix-moretea
Date: Mon, 26 Aug 2019 21:42:54 +0000
Message-ID: <67534.rc317811705@nixpkgs.nixlore.dev>
In-Reply-To: <67534.rc317806875@nixpkgs.nixlore.dev>
References: <67534@nixpkgs.nixlore.dev> <67534.rc317806875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67534#discussion_r317811705
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
> @@ -1,10 +1,8 @@
> -{ pkgs, stdenv, fetchFromGitHub, makeWrapper, makeDesktopItem, electron_5, riot-web }:
> +{ pkgs, stdenv, fetchFromGitHub, makeWrapper, makeDesktopItem, electron_5, riot-web, yarn2nix-moretea }:
>  
>  # Note for maintainers:
>  # Versions of `riot-web` and `riot-desktop` should be kept in sync.

Done

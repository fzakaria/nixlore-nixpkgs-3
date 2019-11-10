From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] monero: 0.14.1.2 -> 0.15.0.0
Date: Sun, 10 Nov 2019 20:42:23 +0000
Message-ID: <73162.rc344513989@nixpkgs.nixlore.dev>
In-Reply-To: <73162.rc344512382@nixpkgs.nixlore.dev>
References: <73162@nixpkgs.nixlore.dev> <73162.rc344512382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73162#discussion_r344513989
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero-gui/default.nix b/pkgs/applications/blockchains/monero-gui/default.nix
> @@ -1,27 +1,27 @@
> -{ mkDerivation, lib, makeDesktopItem, fetchFromGitHub
> +{ stdenv, wrapQtAppsHook, makeDesktopItem, fetchFromGitHub

Ok, good to know, thanks.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riot-desktop: wrap with wrapGAppsHook
Date: Mon, 06 Apr 2020 07:35:04 +0000
Message-ID: <84285.rc403884281@nixpkgs.nixlore.dev>
In-Reply-To: <84285.rc403543565@nixpkgs.nixlore.dev>
References: <84285@nixpkgs.nixlore.dev> <84285.rc403543565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84285#discussion_r403884281
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
> @@ -1,7 +1,4 @@
> -{ stdenv, fetchFromGitHub
> -, makeWrapper, makeDesktopItem, mkYarnPackage
> -, electron_7, riot-web, gtk3,
> -}:
> +{ pkgs, stdenv, fetchFromGitHub, makeWrapper, makeDesktopItem, electron_7, riot-web, mkYarnPackage, wrapGAppsHook, glib, gtk3 }:

you can diff on github without whitespace changes.
and I realized I didn't intend to change this.

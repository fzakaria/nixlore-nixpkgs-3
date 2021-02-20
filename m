From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Sat, 20 Feb 2021 15:43:41 +0000
Message-ID: <83434.rc579672412@nixpkgs.nixlore.dev>
In-Reply-To: <83434.patch.3446cf39b4d0@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.patch.3446cf39b4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r579672412
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,91 @@
> +{ lib, stdenv, fetchFromGitHub
> +, autoPatchelfHook
> +, fuse, packer
> +, maven, jdk, jre, makeWrapper, glib, wrapGAppsHook

AFAIR, makeWrapper is redundant - wrapGAppsHook provides the makeWrapper functions (as a dependency).

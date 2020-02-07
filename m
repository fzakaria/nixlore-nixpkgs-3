From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofimoji: init
Date: Fri, 07 Feb 2020 12:18:11 +0000
Message-ID: <78110.rc376362071@nixpkgs.nixlore.dev>
In-Reply-To: <78110.patch.6c949fd4d456@nixpkgs.nixlore.dev>
References: <78110@nixpkgs.nixlore.dev> <78110.patch.6c949fd4d456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78110#discussion_r376362071
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofimoji/default.nix b/pkgs/applications/misc/rofimoji/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, lib, fetchFromGitHub, rofi, xdotool
> +, xsel, python3, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rofimoji";
> +  version = "unstable-2020-01-12";

They have done releases, is there a specific reason to not use a stable release?

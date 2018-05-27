From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamcmd: init at 20180104
Date: Sun, 27 May 2018 21:42:42 +0000
Message-ID: <38878.rc191088752@nixpkgs.nixlore.dev>
In-Reply-To: <38878.rc183223216@nixpkgs.nixlore.dev>
References: <38878@nixpkgs.nixlore.dev> <38878.rc183223216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38878#discussion_r191088752
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/default.nix b/pkgs/games/steam/default.nix
> @@ -19,6 +19,7 @@ let
>          then pkgs.pkgsi686Linux.steamPackages.steam-runtime-wrapped
>          else null;
>      };
> +    steamcmd = callPackage ./steamcmd.nix;

:+1:

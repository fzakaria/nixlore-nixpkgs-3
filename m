From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress: 0.44.10 -> 0.44.11
Date: Tue, 26 Jun 2018 03:29:56 +0000
Message-ID: <42554.rc198003558@nixpkgs.nixlore.dev>
In-Reply-To: <42554.rc197968408@nixpkgs.nixlore.dev>
References: <42554@nixpkgs.nixlore.dev> <42554.rc197968408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42554#discussion_r198003558
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/soundsense.nix b/pkgs/games/dwarf-fortress/soundsense.nix
> @@ -12,7 +12,7 @@
>  
>  stdenv.mkDerivation rec {
>    version = "2016-1_196";
> -  dfVersion = "0.44.10";
> +  dfVersion = "0.44.11";

Do you know why themes aren't installing, and is it for a similar reason?

I get "attribute 'tergel' missing" when trying to set `theme = "tergel"`.

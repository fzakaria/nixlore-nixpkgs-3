From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress: 0.44.10 -> 0.44.11
Date: Tue, 26 Jun 2018 06:14:49 +0000
Message-ID: <42554.rc198023564@nixpkgs.nixlore.dev>
In-Reply-To: <42554.rc197968408@nixpkgs.nixlore.dev>
References: <42554@nixpkgs.nixlore.dev> <42554.rc197968408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42554#discussion_r198023564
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

Yep, that fixed it, will add it to this pull. Still getting a hang of Nix...

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress: 0.44.10 -> 0.44.11
Date: Mon, 25 Jun 2018 23:00:29 +0000
Message-ID: <42554.rc197968408@nixpkgs.nixlore.dev>
In-Reply-To: <42554.patch.24f471170532@nixpkgs.nixlore.dev>
References: <42554@nixpkgs.nixlore.dev> <42554.patch.24f471170532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42554#discussion_r197968408
X-GitHub-Login: matthewbauer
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

You didn't update the hash.

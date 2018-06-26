From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress: 0.44.10 -> 0.44.11
Date: Tue, 26 Jun 2018 03:34:24 +0000
Message-ID: <42554.rc198003999@nixpkgs.nixlore.dev>
In-Reply-To: <42554.rc197968408@nixpkgs.nixlore.dev>
References: <42554@nixpkgs.nixlore.dev> <42554.rc197968408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42554#discussion_r198003999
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

Oops i think that's broken. Could you try replacing this:

https://github.com/numinit/nixpkgs/blob/0bb87fdd3f7bc60102d60be9454ee62fb650a469/pkgs/games/dwarf-fortress/default.nix#L21-L24

with ```inherit themes;```?

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: TWBT & Lazy Pack
Date: Thu, 05 Jul 2018 19:38:21 +0000
Message-ID: <43081.rc200467108@nixpkgs.nixlore.dev>
In-Reply-To: <43081.patch.b0c7245ee5ea@nixpkgs.nixlore.dev>
References: <43081@nixpkgs.nixlore.dev> <43081.patch.b0c7245ee5ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43081#discussion_r200467108
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/twbt/default.nix b/pkgs/games/dwarf-fortress/twbt/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenvNoCC, fetchurl, unzip }:

This is kind of a nitpick but I prefer to just use stdenv & put ```stdenv = stdenvNoCC;```.

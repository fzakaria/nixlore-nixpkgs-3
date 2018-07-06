From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: TWBT & Lazy Pack
Date: Fri, 06 Jul 2018 00:19:37 +0000
Message-ID: <43081.rc200522120@nixpkgs.nixlore.dev>
In-Reply-To: <43081.rc200467108@nixpkgs.nixlore.dev>
References: <43081@nixpkgs.nixlore.dev> <43081.rc200467108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43081#discussion_r200522120
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/twbt/default.nix b/pkgs/games/dwarf-fortress/twbt/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenvNoCC, fetchurl, unzip }:

Oh yes that's make sense. Would it be difficult to make it build from source? They provide a CMakeFiles.txt that looks pretty simple.

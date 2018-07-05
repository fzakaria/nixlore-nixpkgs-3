From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: TWBT & Lazy Pack
Date: Thu, 05 Jul 2018 19:41:46 +0000
Message-ID: <43081.rc200468280@nixpkgs.nixlore.dev>
In-Reply-To: <43081.rc200468160@nixpkgs.nixlore.dev>
References: <43081@nixpkgs.nixlore.dev> <43081.rc200468160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43081#discussion_r200468280
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/lazy-pack.nix b/pkgs/games/dwarf-fortress/lazy-pack.nix
> @@ -0,0 +1,36 @@
> +{ stdenvNoCC, lib, buildEnv, callPackage
> +, dwarf-fortress, themes
> +  # This package should, at any given time, provide an opinionated "optimal"
> +  # DF experience. It's the equivalent of the Lazy Newbie Pack, that is, and
> +  # should contain every utility available.
> +, enableDFHack ? true

Actually I think a few of the wrappers might still be broken.

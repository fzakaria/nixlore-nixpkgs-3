From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion: 3-2019050101 -> 4.0.0
Date: Thu, 07 Nov 2019 09:46:34 +0000
Message-ID: <70610.rc343558213@nixpkgs.nixlore.dev>
In-Reply-To: <70610.patch.c0ef7406f124@nixpkgs.nixlore.dev>
References: <70610@nixpkgs.nixlore.dev> <70610.patch.c0ef7406f124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70610#discussion_r343558213
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/notion/default.nix b/pkgs/applications/window-managers/notion/default.nix
> @@ -1,39 +1,32 @@
> [...]
>  
>  assert enableXft -> libXft != null;
>  
>  let
>    pname = "notion";
> -  version = "3-2017050501";
> -  inherit patches;
> +  version = "4.0.git";

We're not Arch, this derivation doesn't build from the latest git revision :laughing:
Please add the date of the commit, like described in https://nixos.org/nixpkgs/manual/#sec-package-naming

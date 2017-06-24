From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.terminal: 0.6.3 -> 0.8.5.1
Date: Sat, 24 Jun 2017 17:27:35 +0000
Message-ID: <26742.rc123881532@nixpkgs.nixlore.dev>
In-Reply-To: <26742.patch.5e566d3c8a07@nixpkgs.nixlore.dev>
References: <26742@nixpkgs.nixlore.dev> <26742.patch.5e566d3c8a07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26742#discussion_r123881532
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.22/default.nix b/pkgs/desktops/gnome-3/3.22/default.nix
> @@ -238,6 +238,8 @@ let
>  
>    vte_290 = callPackage ./core/vte/2.90.nix { };
>  
> +  vte_291 = callPackage ./core/vte/2.91.nix { };

If there are not breaking changes, I would update `vte_290` and rename it to `vte_29` rather then having a dedicated package.

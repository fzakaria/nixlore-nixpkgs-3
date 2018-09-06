From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi: implement `kodiWithPlugins`, add more plugins
Date: Thu, 06 Sep 2018 20:15:35 +0000
Message-ID: <46196.rc215762595@nixpkgs.nixlore.dev>
In-Reply-To: <46196.patch.031e1cf674fd@nixpkgs.nixlore.dev>
References: <46196@nixpkgs.nixlore.dev> <46196.patch.031e1cf674fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46196#discussion_r215762595
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/plugins.nix b/pkgs/applications/video/kodi/plugins.nix
> @@ -99,7 +178,7 @@ rec {
>      // (mkController "ps")
>      // (mkController "snes");
>  
> -  exodus = (mkKodiPlugin rec {
> +  exodus = mkKodiPlugin rec {

Please drop this plugin as it no longer exists.

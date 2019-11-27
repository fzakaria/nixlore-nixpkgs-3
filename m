From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Wed, 27 Nov 2019 08:40:55 +0000
Message-ID: <74242.rc351152288@nixpkgs.nixlore.dev>
In-Reply-To: <74242.rc350748341@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.rc350748341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r351152288
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/nixos-cinnamon/default.nix b/pkgs/desktops/nixos-cinnamon/default.nix
> @@ -0,0 +1,12 @@
> +self: super:
> +
> +{
> +  cinnamon = super.callPackage ./cinnamon { };
> +  cinnamon-desktop = super.callPackage ./cinnamon-desktop { };
> +  cinnamon-menus = super.callPackage ./cinnamon-menus { };
> +  cinnamon-session = super.callPackage ./cinnamon-session { gconf = super.gnome2.GConf; };

Apparently. I've had to add it again.

From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Drop kdm and kde4 modules
Date: Wed, 15 Feb 2017 23:52:54 +0000
Message-ID: <22677.rc101414290@nixpkgs.nixlore.dev>
In-Reply-To: <22677.rc101410436@nixpkgs.nixlore.dev>
References: <22677@nixpkgs.nixlore.dev> <22677.rc101410436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22677#discussion_r101414290
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -25,12 +25,12 @@ in
>  
>        package = mkOption {
>          type = types.package;
> -        default = pkgs.kde4.quasselDaemon;
> -        defaultText = "pkgs.kde4.quasselDaemon";
> +        default = pkgs.quasselDaemon_qt5;

See #22853.

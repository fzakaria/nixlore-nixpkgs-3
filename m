From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonad service: add .config option
Date: Sat, 15 Dec 2018 13:24:11 +0000
Message-ID: <51206.rc241949588@nixpkgs.nixlore.dev>
In-Reply-To: <51206.rc240802515@nixpkgs.nixlore.dev>
References: <51206@nixpkgs.nixlore.dev> <51206.rc240802515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51206#discussion_r241949588
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
> @@ -48,13 +56,36 @@ in
> [...]
> +          If you use xmonad --recompile, $HOME/.xmonad will be taken as
> +          the configuration, but on the next restart of display-manager
> +          this config will be reapplied.
> +        '';
> +        example = ''
> +          import XMonad
> +
> +          main = xmonad defaultConfig

ah, didn't even know this option existed. Thanks for the feedback!

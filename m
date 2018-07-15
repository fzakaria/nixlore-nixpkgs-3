From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipmenu: init at 5.4.0
Date: Sun, 15 Jul 2018 19:19:30 +0000
Message-ID: <43494.rc202551414@nixpkgs.nixlore.dev>
In-Reply-To: <43494.rc202550823@nixpkgs.nixlore.dev>
References: <43494@nixpkgs.nixlore.dev> <43494.rc202550823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43494#discussion_r202551414
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/clipmenu.nix b/nixos/modules/services/misc/clipmenu.nix
> @@ -0,0 +1,46 @@
> [...]
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.clipmenu;
> +      defaultText = "pkgs.clipmenu";
> +      description = "clipmenu derivation to use.";
> +    };
> +
> +    install = mkOption {

oops yeah I copied it over from another module, fixing

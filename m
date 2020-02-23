From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtk: init
Date: Sun, 23 Feb 2020 08:04:15 +0000
Message-ID: <80865.rc382974199@nixpkgs.nixlore.dev>
In-Reply-To: <80865.patch.4c56dad69198@nixpkgs.nixlore.dev>
References: <80865@nixpkgs.nixlore.dev> <80865.patch.4c56dad69198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80865#discussion_r382974199
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gtk/gtk.nix b/nixos/modules/config/gtk/gtk.nix
> @@ -0,0 +1,160 @@
> [...]
> +        type = types.str;
> +      };
> +    };
> +  };
> +  themeType = types.submodule {
> +    options = {
> +      package = mkOption {
> +        internal = true;

Why is this internal? Shouldn't it have an example and a description, instead of the literalExample below?

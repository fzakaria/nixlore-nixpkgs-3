From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Wed, 26 Feb 2020 23:10:04 +0000
Message-ID: <80037.rc384823435@nixpkgs.nixlore.dev>
In-Reply-To: <80037.rc384782112@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev> <80037.rc384782112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#discussion_r384823435
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
> @@ -0,0 +1,289 @@
> [...]
> +      description = "Extra configuration for the nginx virtual host of Snipe-IT.";
> +    };
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.snipe-it;
> +      description = ''
> +        Snipe-IT package to use. `dataDirectory` argument to package much match

Oops, this comment is actually out of date. Will update next time I’m at a computer.

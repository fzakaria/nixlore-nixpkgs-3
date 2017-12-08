From: "orbekk" <orbekk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Shiny Server package, module and test
Date: Fri, 08 Dec 2017 13:51:39 +0000
Message-ID: <31872.rc155781644@nixpkgs.nixlore.dev>
In-Reply-To: <31872.rc155687435@nixpkgs.nixlore.dev>
References: <31872@nixpkgs.nixlore.dev> <31872.rc155687435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31872#discussion_r155781644
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiny-server.nix b/nixos/modules/services/web-apps/shiny-server.nix
> @@ -0,0 +1,129 @@
> [...]
> +        default = "shiny";
> +        description = "User to run Shiny Server as";
> +      };
> +
> +      siteDir = mkOption {
> +        type = types.path;
> +        default = "${cfg.package}/shiny-server/samples";
> +        defaultText = ''''${cfg.package}/shiny-server/samples'';

Done.

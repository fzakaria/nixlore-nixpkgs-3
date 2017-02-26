From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Sun, 26 Feb 2017 13:18:58 +0000
Message-ID: <18842.rc103104480@nixpkgs.nixlore.dev>
In-Reply-To: <18842.patch.05ce7f1dec26@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev> <18842.patch.05ce7f1dec26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#discussion_r103104480
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -0,0 +1,173 @@
> [...]
> +        '';
> +      description =
> +        ''
> +          The ruleset to be used with nftables.  Should be in a format that
> +          can be loaded using "/bin/nft -f".  The ruleset is updated atomically.
> +        '';
> +    };
> +    networking.nftables.rulesetFile = mkOption {

This is great :smile:

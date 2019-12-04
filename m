From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Wed, 04 Dec 2019 02:44:40 +0000
Message-ID: <72060.rc353525500@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc340285767@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc340285767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r353525500
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -0,0 +1,163 @@
> [...]
> +    autosnap = mkOption {
> +      description = "Whether to automatically take snapshots.";
> +      type = types.nullOr types.bool;
> +      default = null;
> +    };
> +
> +    extraConfig = mkOption {
> +      description = "Extra configuration for this template/dataset";

I implemented this; let me know if it looks good to you.

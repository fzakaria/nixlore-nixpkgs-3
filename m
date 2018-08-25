From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Sat, 25 Aug 2018 14:34:09 +0000
Message-ID: <44994.rc212799955@nixpkgs.nixlore.dev>
In-Reply-To: <44994.patch.9bdd7afc28c8@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev> <44994.patch.9bdd7afc28c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#discussion_r212799955
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,371 @@
> [...]
> +        type = types.str;
> +        default = "localhost";
> +        description = "Database Host";
> +      };
> +      dbtableprefix = mkOption {
> +        type = types.str;
> +        default = "";
> +        description = "Table Prefix in Nextlcoud Database";

typo

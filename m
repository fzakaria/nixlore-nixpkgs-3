From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Thu, 20 Sep 2018 22:46:13 +0000
Message-ID: <44994.rc219340583@nixpkgs.nixlore.dev>
In-Reply-To: <44994.rc214492318@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev> <44994.rc214492318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#discussion_r219340583
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,371 @@
> [...]
> +        description = "Database Name";
> +      };
> +      dbuser = mkOption {
> +        type = types.str;
> +        default = "nextcloud";
> +        description = "Database User";
> +      };
> +      dbpass = mkOption {

Same for admin password.

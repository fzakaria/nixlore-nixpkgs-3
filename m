From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: suggest poolConfig option
Date: Tue, 09 Oct 2018 23:00:07 +0000
Message-ID: <48094.rc223890985@nixpkgs.nixlore.dev>
In-Reply-To: <48094.patch.d2e50b10685e@nixpkgs.nixlore.dev>
References: <48094@nixpkgs.nixlore.dev> <48094.patch.d2e50b10685e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48094#discussion_r223890985
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -114,6 +114,21 @@ in {
>        '';
>      };
>  
> +    poolConfig = mkOption {
> +      type = types.str;

I think this might be a `types.lines`?

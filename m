From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nextcloud: add openFirewall setting
Date: Mon, 12 Nov 2018 06:40:38 +0000
Message-ID: <50256.rc232547041@nixpkgs.nixlore.dev>
In-Reply-To: <50256.rc232544352@nixpkgs.nixlore.dev>
References: <50256@nixpkgs.nixlore.dev> <50256.rc232544352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50256#discussion_r232547041
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -50,6 +53,13 @@ in {
>        default = false;
>        description = "Enable if there is a TLS terminating proxy in front of nextcloud.";
>      };
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = true;

Oh my bad I definitely wanted to set it to false but forgot.

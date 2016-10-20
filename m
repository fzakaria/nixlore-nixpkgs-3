From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quassel-webserver: init at 2.1.1
Date: Thu, 20 Oct 2016 09:03:41 +0000
Message-ID: <19704.rc84239716@nixpkgs.nixlore.dev>
In-Reply-To: <19704.patch.81835ae59a5e@nixpkgs.nixlore.dev>
References: <19704@nixpkgs.nixlore.dev> <19704.patch.81835ae59a5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19704#discussion_r84239716
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/quassel-webserver.nix b/nixos/modules/services/web-apps/quassel-webserver.nix
> @@ -0,0 +1,91 @@
> [...]
> +      enable = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = "Whether to enable the quassel webclient service";
> +      };
> +      pkg = mkOption {
> +        default = pkgs.quassel-webserver;
> +	description = "The quassel-webserver package";

indentation

From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wallabag: init
Date: Tue, 12 Mar 2019 11:19:04 +0000
Message-ID: <54863.rc264628774@nixpkgs.nixlore.dev>
In-Reply-To: <54863.rc264019469@nixpkgs.nixlore.dev>
References: <54863@nixpkgs.nixlore.dev> <54863.rc264019469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54863#discussion_r264628774
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wallabag.nix b/nixos/modules/services/web-apps/wallabag.nix
> @@ -0,0 +1,190 @@
> [...]
> +        type = types.path;
> +        default = "/var/lib/wallabag";
> +        description = ''
> +          Data directory.
> +        '';
> +      };
> +
> +      package = mkOption {

Forget about this, it looks like it's not that bad after all https://github.com/NixOS/nixpkgs/issues/57477

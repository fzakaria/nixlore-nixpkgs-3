From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Sun, 27 Jan 2019 13:06:56 +0000
Message-ID: <53416.rc251235626@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc245869197@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc245869197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r251235626
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale/funkwhale.nix
> @@ -0,0 +1,329 @@
> [...]
> +      '';
> +    };
> +    services.nginx = {
> +      enable = true;
> +      recommendedTlsSettings = true;
> +      recommendedOptimisation = true;
> +      recommendedGzipSettings = true;
> +      recommendedProxySettings = true;

fixed

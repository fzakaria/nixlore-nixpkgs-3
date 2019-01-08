From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 08 Jan 2019 03:34:33 +0000
Message-ID: <53416.rc245869084@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r190079649@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r190079649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r245869084
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale/funkwhale.nix
> @@ -0,0 +1,329 @@
> [...]
> +          Where static files (such as API css or icons) should be compiled on your system?
> +          (Ensure this directory actually exists)
> +        '';
> +      };
> +
> +      django_allowed_hosts = mkOption {
> +        type = types.str;
> +        default = "yourdomain";

Shouldn't be a default.

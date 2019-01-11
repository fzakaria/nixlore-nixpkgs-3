From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Fri, 11 Jan 2019 10:21:27 +0000
Message-ID: <53416.rc247065956@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc245867595@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc245867595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r247065956
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale/funkwhale.nix
> @@ -0,0 +1,329 @@
> [...]
> +        };
> +
> +      };
> +
> +  };
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ mmai ];

You mean the "doc" option ? There is nothing else I can put for a module according to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/meta.nix. The meta info in pkgs/servers/web-apps/funkwhale/default.nix are correctly set I think.

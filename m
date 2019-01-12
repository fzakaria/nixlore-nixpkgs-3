From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Sat, 12 Jan 2019 13:29:12 +0000
Message-ID: <53416.rc247312876@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc245867595@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc245867595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r247312876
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

No problem. Thank you for the detailed review, I'm working on it. I'm afraid that getting rid of pypi2nix will take some time though.

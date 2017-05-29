From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Mon, 29 May 2017 11:59:26 +0000
Message-ID: <25980.rc118922188@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.e4bb4d478854@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.e4bb4d478854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r118922188
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/too-complicated.nix b/pkgs/development/ruby-modules/bundler-env/too-complicated.nix
> @@ -0,0 +1,195 @@
> [...]
> +            echo >&2 ""
> +            exit 1
> +          '';
> +        };
> +    };
> +  };
> +in
> +  bundlerEnv

is this file going to be removed?

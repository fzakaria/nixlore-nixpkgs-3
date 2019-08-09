From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: service module and test
Date: Fri, 09 Aug 2019 20:46:31 +0000
Message-ID: <66399.rc312642657@nixpkgs.nixlore.dev>
In-Reply-To: <66399.rc312607767@nixpkgs.nixlore.dev>
References: <66399@nixpkgs.nixlore.dev> <66399.rc312607767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66399#discussion_r312642657
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/metabase.nix b/nixos/modules/services/misc/metabase.nix
> @@ -0,0 +1,117 @@
> [...]
> +					default = 8443;
> +					description = ''
> +            Listen port over SSL (https) for Metabase.
> +					'';
> +				};
> +
> +				keystore = mkOption {
> +          type = types.nullOr types.path;

~~Ignore me.~~

I knew I had this in my mind as a bad thing to do for a reason!

https://github.com/NixOS/nixpkgs/pull/66346#issuecomment-520121263

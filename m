From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: service module and test
Date: Fri, 09 Aug 2019 18:59:22 +0000
Message-ID: <66399.rc312610744@nixpkgs.nixlore.dev>
In-Reply-To: <66399.patch.69089e990ef5@nixpkgs.nixlore.dev>
References: <66399@nixpkgs.nixlore.dev> <66399.patch.69089e990ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66399#discussion_r312610744
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/metabase.nix b/nixos/modules/services/misc/metabase.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +				port = mkOption {
> +					type = types.port;
> +					default = 8443;
> +					description = ''
> +            Listen port over SSL (https) for Metabase.
> +					'';
> +				};

The formatting is messed up in this file, probably mixed up tabs and spaces (should use spaces in nixpkgs, and if you have an [editorconfig](https://editorconfig.org/) plugin this will be done automatically)

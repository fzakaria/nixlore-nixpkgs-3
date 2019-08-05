From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 00:21:42 +0000
Message-ID: <65283.rc310411068@nixpkgs.nixlore.dev>
In-Reply-To: <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310411068
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,121 @@
> [...]
> +        The log level x2goserver will log at.
> +        Possible levels are: emerg, alert, crit, err, warning, notice, info, debug
> +      '';
> +    };
> +
> +    nxagentDefaultOptions = mkOption {
> +      type = types.listOf types.str;
> +      default = [ "-extension GLX" "-nolisten tcp" ];

Where does this default come from?

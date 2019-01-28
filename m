From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: Add option to include extra plugins
Date: Mon, 28 Jan 2019 16:04:12 +0000
Message-ID: <54562.rc251479818@nixpkgs.nixlore.dev>
In-Reply-To: <54562.rc250877198@nixpkgs.nixlore.dev>
References: <54562@nixpkgs.nixlore.dev> <54562.rc250877198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54562#discussion_r251479818
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -78,6 +83,21 @@ in {
> [...]
> +        default = [ ];
> +        example = literalExample ''
> +          [ "/path/to/plugins.d" ]
> +        '';
> +        description = ''
> +          Extra paths to add to the netdata global "plugins directory"
> +          option.  Useful for when you want to include your own
> +          collection scripts.

@Infinisil I added a link to some documentation for writing a custom plugin.  This should be ready to merge now.

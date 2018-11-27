From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clightning: init module
Date: Tue, 27 Nov 2018 22:53:26 +0000
Message-ID: <50531.rc236879943@nixpkgs.nixlore.dev>
In-Reply-To: <50531.patch.22c48d88016f@nixpkgs.nixlore.dev>
References: <50531@nixpkgs.nixlore.dev> <50531.patch.22c48d88016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50531#discussion_r236879943
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/clightning.nix b/nixos/modules/services/networking/clightning.nix
> @@ -0,0 +1,108 @@
> [...]
> +                clightning data directory
> +              '';
> +            };
> +
> +            config = mkOption {
> +              type = types.lines;
> +              description = ''
> +                Configuration of this clightning node.

Can you link to the docs for the configuration here?

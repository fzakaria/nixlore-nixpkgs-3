From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/wezterm: init
Date: Thu, 17 Dec 2026 22:32:10 +0000
Message-ID: <599780.rc4970160207@nixpkgs.nixlore.dev>
In-Reply-To: <599780.patch.65ff8e497a3d@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev> <599780.patch.65ff8e497a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#discussion_r4970160207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223210.GF3K4ozwin37Pg9NYzdKlSyhVAGyle-m2sO7tleAiOQ@z>

> diff --git a/nixos/modules/programs/wezterm.nix b/nixos/modules/programs/wezterm.nix
> @@ -0,0 +1,135 @@
> [...]
> +                  type = lib.types.str;
> +                in
> +                lib.mkOption {
> +                  inherit description default example;
> +                };
> +            };
> +          };
> +        };

Why are there explicit setting for those?

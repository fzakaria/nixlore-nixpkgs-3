From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/wezterm: init
Date: Thu, 17 Dec 2026 23:16:19 +0000
Message-ID: <599780.rc4970593932@nixpkgs.nixlore.dev>
In-Reply-To: <599780.rc4970160207@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev> <599780.rc4970160207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#discussion_r4970593932
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217231619.94tB4jrh6IbDVrg_sMqpurn5aB--7w4Cv2TaXVOOqQk@z>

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

Because Sometimes I need to sleep, work or study. I just didn't have time to implement the others

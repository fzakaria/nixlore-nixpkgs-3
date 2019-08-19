From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a programs.podman module
Date: Mon, 19 Aug 2019 19:30:35 +0000
Message-ID: <54925.rc315374697@nixpkgs.nixlore.dev>
In-Reply-To: <54925.rc296442989@nixpkgs.nixlore.dev>
References: <54925@nixpkgs.nixlore.dev> <54925.rc296442989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54925#discussion_r315374697
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/podman.nix b/nixos/modules/programs/podman.nix
> @@ -0,0 +1,110 @@
> [...]
> +          "portMappings": true
> +        }
> +      }
> +    ]
> +}
> +    '';
> +
> +    environment.systemPackages = with pkgs; [ cfg.package cfg.conmonPackage cfg.runcPackage ];

To be honest I'm currently only running a container with host network. So I probably haven't really used most the CNI stuff.

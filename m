From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Wed, 06 Mar 2019 17:16:30 +0000
Message-ID: <56423.rc263045751@nixpkgs.nixlore.dev>
In-Reply-To: <56423.rc263038905@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.rc263038905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r263045751
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +                    "disable_functions": "exec,passthru,shell_exec,system"
> +                  }
> +                }
> +              }
> +            }
> +          }
> +        '';
> +        description = literalExample ''Unit configuration in JSON format.'';

Thats correct ? - description = "Unit configuration in JSON format.";

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 26 Feb 2019 12:52:31 +0000
Message-ID: <56411.rc260270156@nixpkgs.nixlore.dev>
In-Reply-To: <56411.patch.5308956121a5@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.patch.5308956121a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r260270156
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/railcar.nix b/nixos/modules/virtualisation/railcar.nix
> @@ -0,0 +1,84 @@
> [...]
> +            default = "x86_64";
> +            description = "Computer architecture type of the container";
> +          };
> +        };   
> +      }));
> +    };
> +
> +    stateDir = mkOption {

```suggestion
    stateDir = mkOption {
      type = types.path;
```

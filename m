From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mongodb: Add authentication support
Date: Mon, 20 May 2019 21:52:16 +0000
Message-ID: <36421.rc285781948@nixpkgs.nixlore.dev>
In-Reply-To: <36421.patch.687faa69f9fd@nixpkgs.nixlore.dev>
References: <36421@nixpkgs.nixlore.dev> <36421.patch.687faa69f9fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36421#discussion_r285781948
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
> @@ -59,6 +60,17 @@ in
>          description = "quieter output";
>        };
>  
> +      enableAuth = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Enable client authentication. Creates a default superuser with username root!";
> +      };

```suggestion
      };
      
```

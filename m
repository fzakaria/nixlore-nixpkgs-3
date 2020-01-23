From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/docker-containers.nix: enhance functionality
Date: Thu, 23 Jan 2020 14:56:10 +0000
Message-ID: <78366.rc370165837@nixpkgs.nixlore.dev>
In-Reply-To: <78366.patch.0fa422068a46@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev> <78366.patch.0fa422068a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366#discussion_r370165837
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -153,6 +163,13 @@ let
>            example = "/var/lib/hello_world";
>          };
>  
> +        containerDependencies = mkOption {
> +          type = with types; listOf str;
> +          default = [];
> +          description = ''

Sure would be nice if I documented this.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: 0.6.5 -> 0.7.2 with service
Date: Sat, 27 May 2017 08:22:51 +0000
Message-ID: <26130.rc118816448@nixpkgs.nixlore.dev>
In-Reply-To: <26130.rc118782293@nixpkgs.nixlore.dev>
References: <26130@nixpkgs.nixlore.dev> <26130.rc118782293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26130#discussion_r118816448
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
> @@ -0,0 +1,196 @@
> [...]
> +          default = "127.0.0.1:8200";
> +          description = ''
> +            The name of the ip interface to listen to.
> +          '';
> +        };
> +
> +        cluster_address = mkOption {
> +          type = types.str;

all right, I'll write that for others string else " ''

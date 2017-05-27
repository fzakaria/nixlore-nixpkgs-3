From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: 0.6.5 -> 0.7.2 with service
Date: Sat, 27 May 2017 18:38:37 +0000
Message-ID: <26130.rc118826467@nixpkgs.nixlore.dev>
In-Reply-To: <26130.rc118781883@nixpkgs.nixlore.dev>
References: <26130@nixpkgs.nixlore.dev> <26130.rc118781883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26130#discussion_r118826467
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
> @@ -0,0 +1,196 @@
> [...]
> +          default = "false";
> +          description = ''
> +            Specifies if TLS will be disabled. Vault assumes TLS by default, so you must explicitly disable TLS to opt-in to insecure communication.
> +          '';
> +        };
> +        
> +        tls_min_version = mkOption {
> +          type = types.str;

Done

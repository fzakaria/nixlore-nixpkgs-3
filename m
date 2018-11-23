From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Fri, 23 Nov 2018 00:51:31 +0000
Message-ID: <50618.rc235833242@nixpkgs.nixlore.dev>
In-Reply-To: <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r235833242
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,196 @@
> [...]
> +        type = types.path;
> +        default = "/var/lib/bitcoind";
> +        description = "The data directory for bitcoind.";
> +      };
> +
> +      user = mkOption {
> +        type = types.str;
> +        default = "bitcoin";

bitcoind would be more consistent

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Mon, 04 Mar 2019 20:44:59 +0000
Message-ID: <55422.rc262234769@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.3325773754f8@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.3325773754f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r262234769
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,114 @@
> [...]
> +        example = "email%40example.org";
> +        description = "url encoded email address to register with pool.";
> +      };
> +
> +      power = mkOption {
> +        type = types.int;
> +        default = 115;
> +        description = "miner max watt usage.";

All descriptions should start with a capital letter.

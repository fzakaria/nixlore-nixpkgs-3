From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sat, 20 Apr 2019 17:05:14 +0000
Message-ID: <55422.rc277140529@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.3325773754f8@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.3325773754f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r277140529
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,114 @@
> [...]
> +        default = false;
> +        description = "Enable ethminer ether mining.";
> +      };
> +
> +      recheckInterval = mkOption {
> +        type = types.int;
> +        default = 2000;
> +        description = "Interval in milliseconds to farm recheck.";

You still haven't changed this.. https://github.com/NixOS/nixpkgs/pull/55422#discussion_r272756608

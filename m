From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sat, 20 Apr 2019 20:01:39 +0000
Message-ID: <55422.rc277144912@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc277140529@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc277140529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r277144912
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

Ah yeah, sorry you did change it, but I had to mention it again because this sentence sounds wrong to me still, which is why I suggested "between" in the first place.

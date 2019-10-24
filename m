From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openarena: add module and test
Date: Thu, 24 Oct 2019 10:48:37 +0000
Message-ID: <71789.rc338505935@nixpkgs.nixlore.dev>
In-Reply-To: <71789.rc338040936@nixpkgs.nixlore.dev>
References: <71789@nixpkgs.nixlore.dev> <71789.rc338040936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71789#discussion_r338505935
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/openarena.nix b/nixos/modules/services/games/openarena.nix
> @@ -0,0 +1,61 @@
> [...]
> +      openPorts = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to open firewall ports for " + name;
> +      };
> +
> +      extraFlags = mkOption {
> +        type = types.string;

Done.

From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Mon, 21 Dec 2026 14:49:50 +0000
Message-ID: <593588.rc5002978712@nixpkgs.nixlore.dev>
In-Reply-To: <593588.rc4993427196@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.rc4993427196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r5002978712
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
> @@ -0,0 +1,294 @@
> [...]
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Whether to open the firewall for the configured port.";
> +    };
> +
> +    dataDir = lib.mkOption {

ah yes sorry was reviewing from my device so I lost mental context scrolling back and forth. This one can go either way def my preference not required.

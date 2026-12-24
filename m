From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Thu, 24 Dec 2026 06:40:28 +0000
Message-ID: <593588.rc5043109957@nixpkgs.nixlore.dev>
In-Reply-To: <593588.rc5003293725@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.rc5003293725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r5043109957
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
> @@ -0,0 +1,293 @@
> [...]
> +
> +        NoNewPrivileges = true;
> +        PrivateTmp = true;
> +        ProtectSystem = "strict";
> +        ProtectHome = true;
> +        ReadWritePaths = [
> +          cfg.settings.CLEANUPARR_CONFIG_PATH
> +          cfg.settings.CLEANUPARR_LOGS_PATH

I'll leave it then

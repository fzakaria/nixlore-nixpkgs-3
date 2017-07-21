From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: init at 3.4.9
Date: Fri, 21 Jul 2017 16:43:39 +0000
Message-ID: <27508.rc128807381@nixpkgs.nixlore.dev>
In-Reply-To: <27508.patch.4b42fc4b8a96@nixpkgs.nixlore.dev>
References: <27508@nixpkgs.nixlore.dev> <27508.patch.4b42fc4b8a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27508#discussion_r128807381
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/exhibitor.nix b/nixos/modules/services/misc/exhibitor.nix
> @@ -0,0 +1,361 @@
> [...]
> +      zkConfigRetry = mkOption {
> +        type = types.submodule {
> +          options = {
> +            sleepMs = mkOption {
> +              type = types.int;
> +            };
> +            retryQuantity = mkOption {
> +              type = types.int;

Description lacking again!

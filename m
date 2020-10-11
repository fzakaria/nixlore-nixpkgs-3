From: "nuxeh" <nuxeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] domoticz: init at 2020.2
Date: Sun, 11 Oct 2020 11:44:53 +0000
Message-ID: <86404.rc502904549@nixpkgs.nixlore.dev>
In-Reply-To: <86404.rc502794568@nixpkgs.nixlore.dev>
References: <86404@nixpkgs.nixlore.dev> <86404.rc502794568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86404#discussion_r502904549
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/domoticz.nix b/nixos/modules/services/misc/domoticz.nix
> @@ -0,0 +1,89 @@
> [...]
> +in {
> +
> +  options = {
> +
> +    services.domoticz = {
> +      enable = mkEnableOption pkgDesc;
> +
> +      user = mkOption {

Interesting, hadn't heard about this, and previously thought having a configuration option for state dir was a bit clunky.

But thanks, merged.

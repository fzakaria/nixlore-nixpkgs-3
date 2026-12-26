From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paseo: init module
Date: Sat, 26 Dec 2026 13:54:50 +0000
Message-ID: <587943.rc5060860064@nixpkgs.nixlore.dev>
In-Reply-To: <587943.rc4987433932@nixpkgs.nixlore.dev>
References: <587943@nixpkgs.nixlore.dev> <587943.rc4987433932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587943#discussion_r5060860064
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/paseo.nix b/nixos/modules/services/development/paseo.nix
> @@ -0,0 +1,179 @@
> [...]
> +in
> +{
> +  options.services.paseo = {
> +    enable = mkEnableOption "Paseo, a daemon that orchestrates coding agents";
> +
> +    package = mkPackageOption pkgs "paseo" { };
> +
> +    user = mkOption {

Well, maybe this is more a home-manager module... 🤔

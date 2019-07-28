From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wifi: Include CRDA regulatory database
Date: Sun, 28 Jul 2019 21:59:54 +0000
Message-ID: <65335.rc308020296@nixpkgs.nixlore.dev>
In-Reply-To: <65335.rc307037060@nixpkgs.nixlore.dev>
References: <65335@nixpkgs.nixlore.dev> <65335.rc307037060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65335#discussion_r308020296
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -177,7 +177,7 @@ in {
>        basePackages = mkOption {
>          type = types.attrsOf types.package;
>          default = { inherit (pkgs)
> -                            networkmanager modemmanager wpa_supplicant
> +                            networkmanager modemmanager wpa_supplicant crda

Done.

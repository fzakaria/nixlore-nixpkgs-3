From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: add LOGO to /etc/os-release
Date: Sat, 05 Jan 2019 14:45:17 +0000
Message-ID: <53435.rc245479505@nixpkgs.nixlore.dev>
In-Reply-To: <53435.patch.21327795ceec@nixpkgs.nixlore.dev>
References: <53435@nixpkgs.nixlore.dev> <53435.patch.21327795ceec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53435#discussion_r245479505
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -93,6 +93,7 @@ in
>          VERSION_CODENAME=${toLower cfg.codeName}
>          VERSION_ID="${cfg.version}"
>          PRETTY_NAME="NixOS ${cfg.version} (${cfg.codeName})"
> +        LOGO="nix-snowflake"

is this a logo which exists?

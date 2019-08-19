From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Mon, 19 Aug 2019 21:34:56 +0000
Message-ID: <66392.rc315422114@nixpkgs.nixlore.dev>
In-Reply-To: <66392.rc315419462@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.rc315419462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315422114
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -0,0 +1,104 @@
> [...]
> +      enable = mkEnableOption "Qt5 themeing configuration";
> +
> +      platformTheme = mkOption {
> +        type = types.enum [
> +          "gtk2"
> +          "gnome"
> +        ];
> +        default = null;

Did that now

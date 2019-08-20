From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Tue, 20 Aug 2019 03:24:38 +0000
Message-ID: <66392.rc315493128@nixpkgs.nixlore.dev>
In-Reply-To: <66392.rc315490822@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.rc315490822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315493128
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +      style = mkOption {
> +        type = types.enum [
> +          "adwaita"
> +          "cleanlooks"
> +          "gtk2"
> +          "motif"
> +          "plastique"

(I'm guessing you're a qt5ct user :) ) I think it's use isn't compatible with this, and I pretty sure the theme engines require styles that support them to be set somehow.

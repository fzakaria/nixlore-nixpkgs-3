From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Tue, 20 Aug 2019 02:56:13 +0000
Message-ID: <66392.rc315488675@nixpkgs.nixlore.dev>
In-Reply-To: <66392.patch.1d0d69a214a8@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.patch.1d0d69a214a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315488675
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -0,0 +1,102 @@
> [...]
> +in
> +
> +{
> +
> +  options = {
> +    qt5 = {
> +
> +      enable = mkEnableOption "Qt5 themeing configuration";

themeing → theming

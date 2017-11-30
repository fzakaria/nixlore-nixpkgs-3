From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xfce.xfdesktop: appending bug fix
Date: Thu, 30 Nov 2017 14:14:49 +0000
Message-ID: <32204.rc154085098@nixpkgs.nixlore.dev>
In-Reply-To: <32204.patch.58b7c03527f8@nixpkgs.nixlore.dev>
References: <32204@nixpkgs.nixlore.dev> <32204.patch.58b7c03527f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32204#discussion_r154085098
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/core/xfdesktop.nix b/pkgs/desktops/xfce/core/xfdesktop.nix
> @@ -19,6 +19,13 @@ stdenv.mkDerivation rec {
>        libglade xfce4panel thunar exo garcon libnotify hicolor_icon_theme
>      ];
>  
> +  patches =
> +    [
> +      (fetchurl {
> +      url = https://git.xfce.org/users/eric/xfdesktop/patch/?id=cc311b61b82b7510a3a6cb0952d3a331e3551e05;

You can use directly https://git.xfce.org/xfce/xfdesktop/patch?id=157f5b55cfc3629d595ef38984278de5915aac27

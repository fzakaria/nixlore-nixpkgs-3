From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: mark some broken stuff as broken (WIP)
Date: Mon, 07 Oct 2019 15:34:10 +0000
Message-ID: <70643.rc332089159@nixpkgs.nixlore.dev>
In-Reply-To: <70643.patch.9a2876aa38ea@nixpkgs.nixlore.dev>
References: <70643@nixpkgs.nixlore.dev> <70643.patch.9a2876aa38ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70643#discussion_r332089159
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/default.nix
> @@ -45,5 +45,6 @@ stdenv.mkDerivation rec {
>      description = "Global Menu applet for XFCE4";
>      license = licenses.lgpl3;
>      maintainers = with maintainers; [ jD91mZM2 ];
> +    meta.broken = true;

tbh, this is just not being maintained by its maintainer in nixpkgs.
There's releases that probably fixed it https://github.com/rilian-la-te/vala-panel-appmenu/releases.

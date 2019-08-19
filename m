From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xfce4-14: init
Date: Mon, 19 Aug 2019 15:01:40 +0000
Message-ID: <66859.rc315259105@nixpkgs.nixlore.dev>
In-Reply-To: <66859.patch.ae1cb0bdf98a@nixpkgs.nixlore.dev>
References: <66859@nixpkgs.nixlore.dev> <66859.patch.ae1cb0bdf98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66859#discussion_r315259105
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
> @@ -0,0 +1,159 @@
> [...]
> +      gnome3.adwaita-icon-theme
> +      hicolor-icon-theme
> +      tango-icon-theme
> +      xfce4-icon-theme
> +
> +      desktop-file-utils
> +      shared-mime-info # for update-mime-database
> +      gnome3.dconf

Use dconf module as in #66860

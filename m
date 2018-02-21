From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.no-title-bar: init at 8
Date: Wed, 21 Feb 2018 21:06:41 +0000
Message-ID: <35281.rc169777502@nixpkgs.nixlore.dev>
In-Reply-To: <35281.rc169742541@nixpkgs.nixlore.dev>
References: <35281@nixpkgs.nixlore.dev> <35281.rc169742541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35281#discussion_r169777502
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/no-title-bar/default.nix b/pkgs/desktops/gnome-3/extensions/no-title-bar/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    glib gettext
> +  ];
> +
> +  buildInputs = [
> +    xorg.xprop xorg.xwininfo

You can remove the `buildInputs` then.

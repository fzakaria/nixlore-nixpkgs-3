From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] libnma: init at 1.8.28
Date: Mon, 16 Mar 2020 02:20:32 +0000
Message-ID: <82699.rc392755127@nixpkgs.nixlore.dev>
In-Reply-To: <82699.patch.50438bd5b158@nixpkgs.nixlore.dev>
References: <82699@nixpkgs.nixlore.dev> <82699.patch.50438bd5b158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82699#discussion_r392755127
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/applet/default.nix b/pkgs/tools/networking/network-manager/applet/default.nix
> @@ -1,37 +1,68 @@
> [...]
> +    polkit
> +    libgudev
> +    modemmanager
> +    jansson
> +    glib-networking
> +    libappindicator-gtk3
> +    gnome3.adwaita-icon-theme
>    ] ++ stdenv.lib.optionals withGnome [ gcr ]; # advanced certificate chooser

No longer seems to be used.

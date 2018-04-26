From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracker-miners: switch to meson, some tweaks
Date: Thu, 26 Apr 2018 11:52:41 +0000
Message-ID: <39534.rc184361228@nixpkgs.nixlore.dev>
In-Reply-To: <39534.patch.728013ad6844@nixpkgs.nixlore.dev>
References: <39534@nixpkgs.nixlore.dev> <39534.patch.728013ad6844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39534#discussion_r184361228
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
> @@ -1,47 +1,82 @@
> [...]
> +    pkgconfig
> +    vala
> +    wrapGAppsHook
> +  ];
>  
> -  nativeBuildInputs = [ vala pkgconfig intltool itstool libxslt wrapGAppsHook ];
> -  # TODO: add libgrss, libenca, libosinfo
> +  # TODO: add libgrss, libenca

What happened to libosinfo?

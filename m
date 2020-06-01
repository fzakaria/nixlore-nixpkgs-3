From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Mon, 01 Jun 2020 23:47:46 +0000
Message-ID: <88767.rc433546383@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429626163@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429626163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433546383
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    gtk3
> +    gnome3.gnome-desktop
> +    gnome3.mutter
> +    wayland
> +    wlroots
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${libdrm.dev}/include/libdrm/";

If you could post the error message, it would be helpful.

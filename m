From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fitnesstrax: init at 0.1.0
Date: Thu, 26 Mar 2020 20:47:00 +0000
Message-ID: <83336.rc398881255@nixpkgs.nixlore.dev>
In-Reply-To: <83336.rc398834795@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev> <83336.rc398834795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336#discussion_r398881255
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pkgs.gnome2.pango
> +    pkgs.cairo
> +    pkgs.glib
> +    pkgs.gdk_pixbuf
> +    pkgs.gtkd
> +    pkgs.gtk3
> +    wrapGAppsHook
> +    ];

Split. only needed wrapGAppsHook in nativeBuildInputs, and the rest in work in buildInputs.

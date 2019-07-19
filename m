From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: 1.3 -> 1.4
Date: Fri, 19 Jul 2019 19:14:18 +0000
Message-ID: <65101.rc305490944@nixpkgs.nixlore.dev>
In-Reply-To: <65101.patch.5090b2535d68@nixpkgs.nixlore.dev>
References: <65101@nixpkgs.nixlore.dev> <65101.patch.5090b2535d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65101#discussion_r305490944
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mako/default.nix b/pkgs/applications/misc/mako/default.nix
> @@ -1,33 +1,22 @@
> [...]
> -
>    nativeBuildInputs = [ meson ninja pkgconfig scdoc wayland-protocols ];
>    buildInputs = [ systemd pango cairo gdk_pixbuf wayland ];
>  
> -  mesonFlags = [
> -    "-Dicons=enabled" "-Dman-pages=enabled" "-Dzsh-completions=true"
> -  ];
> +  mesonFlags = [ "-Dzsh-completions=true" ];

https://github.com/NixOS/nixpkgs/commit/e529ec326338f660d14fa220b8440d5613d464a0

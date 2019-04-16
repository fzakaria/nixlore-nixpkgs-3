From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtranslator: init at 3.32.0
Date: Tue, 16 Apr 2019 23:50:46 +0000
Message-ID: <59746.rc276034450@nixpkgs.nixlore.dev>
In-Reply-To: <59746.patch.5c1d710a6b7c@nixpkgs.nixlore.dev>
References: <59746@nixpkgs.nixlore.dev> <59746.patch.5c1d710a6b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59746#discussion_r276034450
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gtranslator/default.nix b/pkgs/tools/text/gtranslator/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ninja
> +    pkgconfig
> +    itstool
> +    python3
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [

`gettextpo` https://gitlab.gnome.org/GNOME/gtranslator/blob/3.32.0/meson.build#L117 ?

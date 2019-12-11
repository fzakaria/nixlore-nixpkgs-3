From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snippetpixie: init at 1.2.2
Date: Wed, 11 Dec 2019 10:42:17 +0000
Message-ID: <75472.rc356523028@nixpkgs.nixlore.dev>
In-Reply-To: <75472.patch.374d587e73f6@nixpkgs.nixlore.dev>
References: <75472@nixpkgs.nixlore.dev> <75472.patch.374d587e73f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75472#discussion_r356523028
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/snippetpixie/default.nix b/pkgs/tools/text/snippetpixie/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    at-spi2-core
> +    dbus
> +    ibus
> +    json-glib
> +    pantheon.granite
> +    pantheon.elementary-gtk-theme
> +    pantheon.elementary-icon-theme
> +  ];

can you add `glib`? It's in the dependencies https://github.com/bytepixie/snippetpixie/blob/9f475d327ae5d3073ca16a2e34769f9cefc12792/meson.build#L30, and it's namespace is used in at least one call.

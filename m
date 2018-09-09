From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Sun, 09 Sep 2018 20:34:51 +0000
Message-ID: <46365.rc216169402@nixpkgs.nixlore.dev>
In-Reply-To: <46365.rc216137664@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev> <46365.rc216137664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#discussion_r216169402
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quilter/default.nix b/pkgs/applications/editors/quilter/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    gtk3
> +    gtksourceview
> +    gtkspell3
> +    webkitgtk
> +    gnome3.libgee
> +  ];
> +
> +  LIBRARY_PATH = stdenv.lib.makeLibraryPath [ discount ];

https://github.com/lainsce/quilter/pull/170

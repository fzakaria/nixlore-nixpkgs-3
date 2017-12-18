From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Mon, 18 Dec 2017 01:33:07 +0000
Message-ID: <31094.rc157388283@nixpkgs.nixlore.dev>
In-Reply-To: <31094.rc150377596@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev> <31094.rc150377596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r157388283
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -1,129 +1,142 @@
> [...]
> +    gdk_pixbuf
> +    gobjectIntrospection
> +    gtk2
> +    gtk3
> +    isocodes
> +    json_glib
> +    libnotify
> +    python3Runtime

Dropped `python3Runtime` from the list to avoid confusion.

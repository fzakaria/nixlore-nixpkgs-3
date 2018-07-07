From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Sat, 07 Jul 2018 14:17:57 +0000
Message-ID: <43133.rc200813481@nixpkgs.nixlore.dev>
In-Reply-To: <43133.rc200813159@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.rc200813159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r200813481
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgsignon-glib/default.nix b/pkgs/development/libraries/libgsignon-glib/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    check
> +    gettext
> +    glibcLocales
> +    gobjectIntrospection
> +    libtool
> +    pkgconfig
> +    vala
> +    python

I'm using python3Packages.python and the same for python3Packages.pygobject3 already.

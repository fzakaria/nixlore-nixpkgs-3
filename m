From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 20:10:52 +0000
Message-ID: <75494.rc356810025@nixpkgs.nixlore.dev>
In-Reply-To: <75494.rc356801356@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.rc356801356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356810025
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  propagatedUserEnvPkgs = [
> +    gnome3.gnome-themes-extra
> +    gtk-engine-murrine
> +  ];
> +
> +  installFlags = [

Right, removed it.

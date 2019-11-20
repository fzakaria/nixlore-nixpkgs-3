From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Various GNOME leaf package updates
Date: Wed, 20 Nov 2019 01:55:55 +0000
Message-ID: <73790.rc348258513@nixpkgs.nixlore.dev>
In-Reply-To: <73790.patch.a7f4c78792b6@nixpkgs.nixlore.dev>
References: <73790@nixpkgs.nixlore.dev> <73790.patch.a7f4c78792b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73790#discussion_r348258513
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-user-docs/default.nix b/pkgs/desktops/gnome-3/core/gnome-user-docs/default.nix
> @@ -1,26 +1,42 @@
> [...]
> +  ];
> +
> +  enableParallelBuilding = true;
> +
>    passthru = {
> -    updateScript = gnome3.updateScript { packageName = "gnome-user-docs"; attrPath = "gnome3.gnome-user-docs"; };
> +    updateScript = gnome3.updateScript {
> +      packageName = "gnome-user-docs";

pname?

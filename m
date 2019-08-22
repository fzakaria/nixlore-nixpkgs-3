From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-hexgl: init at unstable-2019-08-21
Date: Thu, 22 Aug 2019 00:08:45 +0000
Message-ID: <67222.rc316451262@nixpkgs.nixlore.dev>
In-Reply-To: <67222.patch.144ac2bd16d8@nixpkgs.nixlore.dev>
References: <67222@nixpkgs.nixlore.dev> <67222.patch.144ac2bd16d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67222#discussion_r316451262
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gthree/default.nix b/pkgs/development/libraries/gthree/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    glib
> +    gtk3
> +    graphene
> +    json-glib
> +  ];
> +
> +  mesonFlags = [
> +    "-Dgtk_doc=true"

From looking at ofborg darwin has problems with the documentation, and it fails to build.

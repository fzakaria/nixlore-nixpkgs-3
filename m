From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envelope: init at 0.0.4
Date: Sat, 12 Oct 2019 18:39:12 +0000
Message-ID: <70763.rc334248931@nixpkgs.nixlore.dev>
In-Reply-To: <70763.rc334191350@nixpkgs.nixlore.dev>
References: <70763@nixpkgs.nixlore.dev> <70763.rc334191350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70763#discussion_r334248931
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/envelope/default.nix b/pkgs/applications/office/envelope/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    pkgconfig
> +    python3
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    git
> +    appstream-glib

You're in luck, I did this yesterday https://github.com/NixOS/nixpkgs/pull/69052/commits/c7cc5ab07bac39acf673d22c85ae21296b3ac2a2

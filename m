From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Mon, 20 Aug 2018 15:53:40 +0000
Message-ID: <45306.rc211314359@nixpkgs.nixlore.dev>
In-Reply-To: <45306.patch.807f3f3b888e@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev> <45306.patch.807f3f3b888e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#discussion_r211314359
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -61,6 +186,104 @@ in
> [...]
> +    users=
> +
> +    [gnome-color-panel]
> +    allowed=true
> +    system=true
> +    users=
> +
> +    [org.gnome.Shell]

Could we not move these to the gnome module now?

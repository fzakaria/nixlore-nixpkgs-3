From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Mon, 20 Aug 2018 15:57:47 +0000
Message-ID: <45306.rc211315861@nixpkgs.nixlore.dev>
In-Reply-To: <45306.rc211314359@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev> <45306.rc211314359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#discussion_r211315861
X-GitHub-Login: worldofpeace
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

These are the defaults upstream. Though I feel the use of geoclue2 implies gnome does it not?

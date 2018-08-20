From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Mon, 20 Aug 2018 15:56:22 +0000
Message-ID: <45306.rc211315335@nixpkgs.nixlore.dev>
In-Reply-To: <45306.rc211314615@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev> <45306.rc211314615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#discussion_r211315335
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -61,6 +186,104 @@ in
> [...]
> +    users=
> +
> +    [epiphany]
> +    allowed=true
> +    system=false
> +    users=
> +
> +    [firefox]

I don't think they would be extra because they're default upstream.

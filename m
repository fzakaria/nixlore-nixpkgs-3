From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-session: init at 4.4.0
Date: Mon, 23 Mar 2020 19:56:46 +0000
Message-ID: <78445.rc396720089@nixpkgs.nixlore.dev>
In-Reply-To: <78445.patch.90931eaa398c@nixpkgs.nixlore.dev>
References: <78445@nixpkgs.nixlore.dev> <78445.patch.90931eaa398c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78445#discussion_r396720089
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    xorg.libX11
> +    xorg.libXext
> +    xapps
> +    xorg.libXau
> +    xorg.libXcomposite
> +
> +    systemd
> +    elogind

```suggestion
```

this is logind extracted from systemd, you likely only need systemd

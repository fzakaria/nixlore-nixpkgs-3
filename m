From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gshogi: init at 0.5.1
Date: Tue, 12 Jun 2018 09:32:07 +0000
Message-ID: <41840.rc194673212@nixpkgs.nixlore.dev>
In-Reply-To: <41840.rc194514117@nixpkgs.nixlore.dev>
References: <41840@nixpkgs.nixlore.dev> <41840.rc194514117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41840#discussion_r194673212
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gshogi/default.nix b/pkgs/games/gshogi/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    pygobject3
> +    pycairo
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A graphical implementation of the Shogi board game, also known as Japanese Chess";
> +    homepage = http://johncheetham.com/projects/gshogi/;
> +    license = licenses.gpl3;

Thanks. Didn't have any darwin machines available, so I thought might as well try. Changed now.

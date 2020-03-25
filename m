From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvls: init at 0.20
Date: Wed, 25 Mar 2020 23:06:59 +0000
Message-ID: <83386.rc398224405@nixpkgs.nixlore.dev>
In-Reply-To: <83386.patch.f191c19761d5@nixpkgs.nixlore.dev>
References: <83386@nixpkgs.nixlore.dev> <83386.patch.f191c19761d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83386#discussion_r398224405
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gvls/default.nix b/pkgs/development/tools/gvls/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    vala
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Language Server Provider for Vala";
> +    homepage = "https://gitlab.gnome.org/esodan/gvls";
> +    license = licenses.lgpl3;
> +    maintainers = with maintainers; [ worldofpeace ];

hmm, maybe this should be the gnome team

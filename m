From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvls: init at 0.20
Date: Mon, 18 Jan 2021 13:33:18 +0000
Message-ID: <83386.rc559569328@nixpkgs.nixlore.dev>
In-Reply-To: <83386.patch.f191c19761d5@nixpkgs.nixlore.dev>
References: <83386@nixpkgs.nixlore.dev> <83386.patch.f191c19761d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83386#discussion_r559569328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gvls/default.nix b/pkgs/development/tools/gvls/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    libgee
> +    vala
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Language Server Provider for Vala";
> +    homepage = "https://gitlab.gnome.org/esodan/gvls";
> +    license = licenses.lgpl3;

Plus or only?

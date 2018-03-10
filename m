From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Sat, 10 Mar 2018 13:08:36 +0000
Message-ID: <34416.rc173621970@nixpkgs.nixlore.dev>
In-Reply-To: <34416.rc173620483@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev> <34416.rc173620483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#discussion_r173621970
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libkkc/default.nix b/pkgs/tools/inputmethods/libkkc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    intltool glib pkgconfig
> +  ];
> +
> +  buildInputs = [ marisa libkkc-data ];
> +
> +  propagatedBuildInputs = [ gnome3.libgee json_glib ];
> +
> +  configureFlags = [ "--disable-static --disable-silent-rules" ];

fixed

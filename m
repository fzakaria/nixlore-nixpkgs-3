From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foliate: init at 1.5.3
Date: Fri, 19 Jul 2019 03:41:38 +0000
Message-ID: <64536.rc305192033@nixpkgs.nixlore.dev>
In-Reply-To: <64536.patch.90e2e171e506@nixpkgs.nixlore.dev>
References: <64536@nixpkgs.nixlore.dev> <64536.patch.90e2e171e506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64536#discussion_r305192033
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    gsettings-desktop-schemas
> +    gobject-introspection
> +    # TODO: Add once packaged, unclear how language packages best handled
> +    # hyphen
> +    dict # dictd for offline dictionary support
> +  ];
> +
> +  doCheck = true;

I don't see any checks in the repo.

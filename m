From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foliate: init at 1.5.3
Date: Tue, 23 Jul 2019 05:48:27 +0000
Message-ID: <64536.rc306137446@nixpkgs.nixlore.dev>
In-Reply-To: <64536.patch.90e2e171e506@nixpkgs.nixlore.dev>
References: <64536@nixpkgs.nixlore.dev> <64536.patch.90e2e171e506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64536#discussion_r306137446
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    ninja
> +    pkgconfig
> +    gettext
> +    python3
> +    desktop-file-utils
> +    wrapGAppsHook
> +    hicolor-icon-theme
> +  ];

```suggestion
  ];

```

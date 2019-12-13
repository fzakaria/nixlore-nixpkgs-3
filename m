From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Fri, 13 Dec 2019 21:27:26 +0000
Message-ID: <75138.rc357839566@nixpkgs.nixlore.dev>
In-Reply-To: <75138.rc357798898@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.rc357798898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r357839566
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    glib
> +    gtk3
> +    libgnomekbd
> +    libxklavier
> +    (python3.withPackages(ps: with ps; [ pygobject3 ]))

https://github.com/NixOS/nixpkgs/pull/75138#discussion_r355111509

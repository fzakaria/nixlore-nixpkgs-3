From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skanlite: init at 2.0.1
Date: Thu, 07 Sep 2017 01:42:24 +0000
Message-ID: <29060.rc137430312@nixpkgs.nixlore.dev>
In-Reply-To: <29060.patch.c4c187ed7226@nixpkgs.nixlore.dev>
References: <29060@nixpkgs.nixlore.dev> <29060.patch.c4c187ed7226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29060#discussion_r137430312
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/skanlite/default.nix b/pkgs/applications/office/skanlite/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    qtbase
> +    kcoreaddons kdoctools ki18n kio kxmlgui ktextwidgets
> +    libksane
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {

`license = licenses.gpl2;`

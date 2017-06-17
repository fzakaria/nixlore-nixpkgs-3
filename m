From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: atril: init at 1.19.0
Date: Sat, 17 Jun 2017 09:21:23 +0000
Message-ID: <25765.rc122564953@nixpkgs.nixlore.dev>
In-Reply-To: <25765.patch.9c72fd260465@nixpkgs.nixlore.dev>
References: <25765@nixpkgs.nixlore.dev> <25765.patch.9c72fd260465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25765#discussion_r122564953
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    poppler
> +    mate.mate-desktop
> +  ];
> +
> +  configureFlags = [ "--disable-caja" ];
> +  
> +  meta = {
> +    description = "Atril is a simple multi-page document viewer for the MATE desktop";

`description` should not contain the package name.

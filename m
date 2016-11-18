From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Fri, 18 Nov 2016 17:59:46 +0000
Message-ID: <20531.rc88706216@nixpkgs.nixlore.dev>
In-Reply-To: <20531.patch.63f20f79fa21@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev> <20531.patch.63f20f79fa21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#discussion_r88706216
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/kde-5/applications/default.nix b/pkgs/desktops/kde-5/applications/default.nix
> @@ -31,35 +31,74 @@ let
> [...]
>      filelight = callPackage ./filelight.nix {};
>      gpgmepp = callPackage ./gpgmepp.nix {};
> +    grantleetheme = callPackage ./grantleetheme.nix {};
>      gwenview = callPackage ./gwenview.nix {};
> +    incidenceeditor = callPackage ./incidenceeditor.nix {};
> +    kalarmcal = callPackage ./kalarmcal.nix {};
>      kate = callPackage ./kate.nix {};
> -    kdenlive = callPackage ./kdenlive.nix {};

Why was `kdenlive` removed?

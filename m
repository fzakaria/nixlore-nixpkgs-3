From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chili sddm theme
Date: Sun, 01 Nov 2020 01:57:55 +0000
Message-ID: <59016.rc515563830@nixpkgs.nixlore.dev>
In-Reply-To: <59016.patch.77698567dbc6@nixpkgs.nixlore.dev>
References: <59016@nixpkgs.nixlore.dev> <59016.patch.77698567dbc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59016#discussion_r515563830
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17207,6 +17207,8 @@ in
>  
>    camingo-code = callPackage ../data/fonts/camingo-code { };
>  
> +  chili-theme = libsForQt5.callPackage ../data/themes/chili/chili.nix {};

How about use default.nix instead of chili.nix? Other files under theme dir use default.nix

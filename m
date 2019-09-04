From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.wsmatrix: new package
Date: Wed, 04 Sep 2019 23:33:03 +0000
Message-ID: <67876.rc321017335@nixpkgs.nixlore.dev>
In-Reply-To: <67876.patch.f6908f155b6f@nixpkgs.nixlore.dev>
References: <67876@nixpkgs.nixlore.dev> <67876.patch.f6908f155b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67876#discussion_r321017335
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22650,6 +22650,7 @@ in
>      timepp = callPackage ../desktops/gnome-3/extensions/timepp { };
>      topicons-plus = callPackage ../desktops/gnome-3/extensions/topicons-plus { };
>      window-corner-preview = callPackage ../desktops/gnome-3/extensions/window-corner-preview { };
> +    wsmatrix = callPackage ../desktops/gnome-3/extensions/wsmatrix.nix { };

Can you move `wsmatrix.nix` to `wsmatrix/default.nix` to match the convention of the other extensions?

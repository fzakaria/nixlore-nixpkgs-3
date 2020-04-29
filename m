From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk3:_3.24.18_=E2=86=92_3.24.20?=
Date: Wed, 29 Apr 2020 17:17:16 +0000
Message-ID: <86318.rc417480428@nixpkgs.nixlore.dev>
In-Reply-To: <86318.patch.d518884d3899@nixpkgs.nixlore.dev>
References: <86318@nixpkgs.nixlore.dev> <86318.patch.d518884d3899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86318#discussion_r417480428
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -71,12 +71,17 @@ stdenv.mkDerivation rec {
>        sha256 = "0g6fhqcv8spfy3mfmxpyji93k8d4p4q4fz1v9a1c1cgcwkz41d7p";
>      })
>  
> -    # https://gitlab.gnome.org/GNOME/gtk/merge_requests/1002
> -    ./patches/01-build-Fix-path-handling-in-pkgconfig.patch
> +    # Fix path handling in pkg-config
> +    # https://gitlab.gnome.org/GNOME/gtk/merge_requests/1793

it's soo confusing that Matthias would reject it and then accept this patch later on :grin:

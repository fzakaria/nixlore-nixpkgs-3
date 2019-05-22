From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdk-pixbuf: rename from gdk_pixbuf
Date: Wed, 22 May 2019 14:30:09 +0000
Message-ID: <61876.rc286521143@nixpkgs.nixlore.dev>
In-Reply-To: <61876.patch.07bbae0bb721@nixpkgs.nixlore.dev>
References: <61876@nixpkgs.nixlore.dev> <61876.patch.07bbae0bb721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61876#discussion_r286521143
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/way-cooler/crates-io.nix b/pkgs/applications/window-managers/way-cooler/crates-io.nix
> @@ -546,76 +546,76 @@ rec {
>  # end
>  # gdk-pixbuf-0.2.0
>  
> -  crates.gdk_pixbuf."0.2.0" = deps: { features?(features_.gdk_pixbuf."0.2.0" deps {}) }: buildRustCrate {
> +  crates.gdk-pixbuf."0.2.0" = deps: { features?(features_.gdk-pixbuf."0.2.0" deps {}) }: buildRustCrate {

**Note**: I probably need to regenerate this file.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpredict: init at 1.3
Date: Fri, 08 Dec 2017 16:48:57 +0000
Message-ID: <32436.rc155822332@nixpkgs.nixlore.dev>
In-Reply-To: <32436.patch.2577329b6913@nixpkgs.nixlore.dev>
References: <32436@nixpkgs.nixlore.dev> <32436.patch.2577329b6913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32436#discussion_r155822332
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gpredict/default.nix b/pkgs/applications/science/astronomy/gpredict/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, gtk2-x11, glib, curl, goocanvas, intltool  
> +} : 
> +
> +let
> +  version = "1.3";
> +in 
> +  stdenv.mkDerivation {
> +    name = "gpredict-${version}";

2 char indentation

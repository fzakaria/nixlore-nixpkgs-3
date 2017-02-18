From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Intercal: a little fix
Date: Sat, 18 Feb 2017 12:09:59 +0000
Message-ID: <22244.rc101891837@nixpkgs.nixlore.dev>
In-Reply-To: <22244.rc101887797@nixpkgs.nixlore.dev>
References: <22244@nixpkgs.nixlore.dev> <22244.rc101887797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22244#discussion_r101891837
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/intercal/default.nix b/pkgs/development/compilers/intercal/default.nix
> @@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
>    [ pkgconfig bison flex makeWrapper ];
>  
>    # Intercal invokes gcc, so we need an explicit PATH
> +

Done!

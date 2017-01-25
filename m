From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bye bye MD5
Date: Wed, 25 Jan 2017 08:07:24 +0000
Message-ID: <22101.rc97726428@nixpkgs.nixlore.dev>
In-Reply-To: <22101.patch.38cc58896c9c@nixpkgs.nixlore.dev>
References: <22101@nixpkgs.nixlore.dev> <22101.patch.38cc58896c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22101#discussion_r97726428
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/warsow/default.nix b/pkgs/games/warsow/default.nix
> @@ -59,5 +59,6 @@ stdenv.mkDerivation rec {
>      license = licenses.unfreeRedistributable;
>      maintainers = with maintainers; [ astsmtl ];
>      platforms = platforms.linux;
> +    broken = true; # Depends on a specific old libjpeg version

cc @astsmtl

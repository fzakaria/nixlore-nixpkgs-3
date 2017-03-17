From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/0]_ppsspp:_1.1.0_=E2=86=92_1.3?=
Date: Fri, 17 Mar 2017 01:20:02 +0000
Message-ID: <23970.rc106567656@nixpkgs.nixlore.dev>
In-Reply-To: <23970.r27496381@nixpkgs.nixlore.dev>
References: <23970@nixpkgs.nixlore.dev> <23970.r27496381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23970#discussion_r106567656
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
> @@ -14,9 +14,9 @@ stdenv.mkDerivation rec{
> [...]
> -    rev = "8c8e5de89d52b8bcb968227d96cbf049d04d1241";
> +    rev = "6d0d36bf914a3f5373627a362d65facdcfbbfe5f";
>      fetchSubmodules = true;
> -    sha256 = "1q21qskzni0nvz2yi2m17gjh4i9nrs2l4fm4y2dww9m29xpvzw3x";
> +    sha256 = "0l8vgdlw657r8gv7rz8iqa6zd9zrbzw10pwhcnahzil7w9qrd03g";
>    };
>  
>    buildInputs = [ zlib libpng pkgconfig qt4 qmake4Hook ]

pkgconfig qmake4Hook belongs in nativeBuildInputs

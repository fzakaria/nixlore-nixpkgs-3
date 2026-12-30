From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seamly2d: 2025.8.4.217 -> 2026.12.28.131
Date: Wed, 30 Dec 2026 17:44:27 +0000
Message-ID: <609432.rc5101164282@nixpkgs.nixlore.dev>
In-Reply-To: <609432.patch.9126adb1a2df@nixpkgs.nixlore.dev>
References: <609432@nixpkgs.nixlore.dev> <609432.patch.9126adb1a2df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609432#discussion_r5101164282
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230174427.NbLqNgAugQs935bUugeupCDA9a3dZ_qb4afwUkYIP04@z>

> diff --git a/pkgs/by-name/se/seamly2d/package.nix b/pkgs/by-name/se/seamly2d/package.nix
> @@ -14,43 +14,44 @@
> [...]
>      qtPython
> -    libsForQt5.qtbase
> +    qt6Packages.qtbase
>      poppler-utils
> -    libsForQt5.qtxmlpatterns
> -    libsForQt5.qtsvg
> +    qt6Packages.qtsvg
>      libgbm

git, qtPython, libgbm, freetype, libxi, libxrender, libxcb can be removed.

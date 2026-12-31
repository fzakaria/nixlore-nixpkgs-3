From: "ErrorTeaPot" <ErrorTeaPot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seamly2d: 2025.8.4.217 -> 2026.12.28.131
Date: Thu, 31 Dec 2026 11:30:54 +0000
Message-ID: <609432.rc5108722762@nixpkgs.nixlore.dev>
In-Reply-To: <609432.rc5101158637@nixpkgs.nixlore.dev>
References: <609432@nixpkgs.nixlore.dev> <609432.rc5101158637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609432#discussion_r5108722762
X-GitHub-Login: ErrorTeaPot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231113054.mgUGuo12msZIhhnSh7qawTsxIUAohhXr-0IP9kgY24k@z>

> diff --git a/pkgs/by-name/se/seamly2d/package.nix b/pkgs/by-name/se/seamly2d/package.nix
> @@ -67,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-r"
>      "CONFIG+=noDebugSymbols"
>      "CONFIG+=no_ccache"
> +    "QT_TOOL.lrelease.binary=${qt6Packages.qttools}/bin/lrelease"

Done

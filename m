From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] djv: 3.1.1 -> 3.8.0, dependencies update, add VuiMuich to maintainers
Date: Sun, 27 Dec 2026 16:36:58 +0000
Message-ID: <604187.rc5067337741@nixpkgs.nixlore.dev>
In-Reply-To: <604187.patch.6fe491b15788@nixpkgs.nixlore.dev>
References: <604187@nixpkgs.nixlore.dev> <604187.patch.6fe491b15788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604187#discussion_r5067337741
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227163658.uilRKeXd8D06B1R3FoKyppd05Nt6jxYEznU_RYaweLU@z>

> diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
> @@ -22,17 +22,18 @@
>    enableTests ? false,
>    enableExamples ? false,
>    enableShared ? !stdenv.hostPlatform.isStatic,
> +  sdl3,

Nit: move this above `freetype` for consistency.

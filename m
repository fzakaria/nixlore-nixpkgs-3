From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fotema: 2.4.2 -> 2.5.2
Date: Wed, 23 Dec 2026 06:25:15 +0000
Message-ID: <600580.rc5028628798@nixpkgs.nixlore.dev>
In-Reply-To: <600580.rc5025628039@nixpkgs.nixlore.dev>
References: <600580@nixpkgs.nixlore.dev> <600580.rc5025628039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600580#discussion_r5028628798
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fotema/package.nix b/pkgs/by-name/fo/fotema/package.nix
> @@ -18,6 +17,7 @@
>    wrapGAppsHook4,
>  
>    libadwaita,
> +  aws-lc,
>    openssl,
>    ffmpeg_8,

Will do - their Flatpak uses the ffmpeg which comes with the GNOME Platform, which uses version 9 so it should be compatible

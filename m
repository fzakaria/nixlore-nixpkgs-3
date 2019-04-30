From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-media-player: remove custom desktopItem
Date: Tue, 30 Apr 2019 08:44:04 +0000
Message-ID: <60444.rc279662048@nixpkgs.nixlore.dev>
In-Reply-To: <60444.rc279589176@nixpkgs.nixlore.dev>
References: <60444@nixpkgs.nixlore.dev> <60444.rc279589176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60444#discussion_r279662048
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
> @@ -72,7 +62,6 @@ in stdenv.mkDerivation rec {
>    postInstall = ''
>      mkdir -p $out/share/{applications,pixmaps}

Thanks!

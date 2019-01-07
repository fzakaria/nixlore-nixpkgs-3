From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilix: 1.8.5 -> 1.8.9
Date: Mon, 07 Jan 2019 04:18:27 +0000
Message-ID: <53532.rc245546590@nixpkgs.nixlore.dev>
In-Reply-To: <53532.rc245543234@nixpkgs.nixlore.dev>
References: <53532@nixpkgs.nixlore.dev> <53532.rc245543234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53532#discussion_r245546590
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tilix/no-dub.patch b/pkgs/applications/misc/tilix/no-dub.patch
> @@ -0,0 +1,26 @@
> [...]
> +index feff315..cb92631 100644
> +--- a/meson.build
> ++++ b/meson.build
> +@@ -93,12 +93,8 @@ source_root = meson.source_root()
> + sources_dir = include_directories('source/')
> + 
> + # Dependencies
> +-# Note relying on dub to fetch and build dependencies before running meson build is temporary due to a bug in Meson 0.48

Didn't particularly look around to see if there was an issue with this, but I did see improvements for dlang hit in 0.49.0.

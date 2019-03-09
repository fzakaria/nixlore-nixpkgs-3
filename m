From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Sat, 09 Mar 2019 15:30:54 +0000
Message-ID: <57036.rc264003314@nixpkgs.nixlore.dev>
In-Reply-To: <57036.patch.d228a2d93f2d@nixpkgs.nixlore.dev>
References: <57036@nixpkgs.nixlore.dev> <57036.patch.d228a2d93f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036#discussion_r264003314
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/minidlna.nix b/nixos/tests/minidlna.nix
> @@ -0,0 +1,39 @@
> [...]
> +          friendlyName = "rpi3";
> +          rootContainer = "B";
> +          extraConfig =
> +	  ''
> +album_art_names=Cover.jpg/cover.jpg/AlbumArtSmall.jpg/albumartsmall.jpg
> +album_art_names=AlbumArt.jpg/albumart.jpg/Album.jpg/album.jpg
> +album_art_names=Folder.jpg/folder.jpg/Thumb.jpg/thumb.jpg
> +notify_interval=60

Can you please correct the invento indentation?

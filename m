From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Sat, 09 Mar 2019 08:04:30 +0000
Message-ID: <57036.rc263990777@nixpkgs.nixlore.dev>
In-Reply-To: <57036.rc263987197@nixpkgs.nixlore.dev>
References: <57036@nixpkgs.nixlore.dev> <57036.rc263987197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036#discussion_r263990777
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/minidlna.nix b/nixos/tests/minidlna.nix
> @@ -0,0 +1,39 @@
> [...]
> +album_art_names=Cover.jpg/cover.jpg/AlbumArtSmall.jpg/albumartsmall.jpg
> +album_art_names=AlbumArt.jpg/albumart.jpg/Album.jpg/album.jpg
> +album_art_names=Folder.jpg/folder.jpg/Thumb.jpg/thumb.jpg
> +notify_interval=60
> +          '';
> +        };
> +      };
> +    client = { ... }: { };

Because i made an error in the test, i opened the port 8200 to check i can curl the server on it from the $client. And then i called that test from within $server instead...

Thanks for pointing it out.

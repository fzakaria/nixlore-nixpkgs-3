From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox with extensions and global config
Date: Sun, 01 Dec 2019 13:38:20 +0000
Message-ID: <74297.rc352345797@nixpkgs.nixlore.dev>
In-Reply-To: <74297.patch.d62478e5c066@nixpkgs.nixlore.dev>
References: <74297@nixpkgs.nixlore.dev> <74297.patch.d62478e5c066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74297#discussion_r352345797
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitignore b/.gitignore
> @@ -15,3 +15,8 @@ result-*
>  /pkgs/development/libraries/qt-5/*/tmp/
>  /pkgs/desktops/kde-5/*/tmp/
>  /pkgs/development/mobile/androidenv/xml/*
> +.envrc
> +.direnv
> +shell.nix
> +.history
> +pkgs/applications/search/deezer-downloader/

I don't have anything against expanding gitignore, but another-package-specific entry is probably too unrelted

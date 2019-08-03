From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 18.2.4 -> 18.2.9
Date: Sat, 03 Aug 2019 12:24:18 +0000
Message-ID: <65473.rc310349967@nixpkgs.nixlore.dev>
In-Reply-To: <65473.rc309045567@nixpkgs.nixlore.dev>
References: <65473@nixpkgs.nixlore.dev> <65473.rc309045567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65473#discussion_r310349967
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>        which
>      ];
>      runtime_lib_paths = lib.makeLibraryPath [
> -      gtk2 glib
> +      gtk3 glib

There are some mentions of gtk 3 in the changelog but it seems to work with either version.
Changelog can be found at https://www.syntevo.com/smartgit/changelog.txt.

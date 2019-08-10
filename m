From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: 2019-01-16 -> 1.5.5
Date: Sat, 10 Aug 2019 12:14:51 +0000
Message-ID: <66389.rc312701028@nixpkgs.nixlore.dev>
In-Reply-To: <66389.patch.c39818d3dcaf@nixpkgs.nixlore.dev>
References: <66389@nixpkgs.nixlore.dev> <66389.patch.c39818d3dcaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66389#discussion_r312701028
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/unstable.nix b/pkgs/applications/office/scribus/unstable.nix
> @@ -1,26 +1,24 @@
> [...]
>  
>  let
>    pythonEnv = python2.withPackages(ps: [ps.tkinter ps.pillow]);
> -  revision = "22806";
>  in
>  stdenv.mkDerivation rec {
> -  name = "scribus-unstable-${version}";
> -  version = "2019-01-16";

It actually appears this  is a downgrade according to the release date
*  2018-04-28

> https://bugs.scribus.net/changelog_page.php?version_id=106

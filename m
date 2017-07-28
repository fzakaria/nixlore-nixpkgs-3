From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: 3.3.0 -> 3.5.0
Date: Fri, 28 Jul 2017 15:48:29 +0000
Message-ID: <27707.rc130122911@nixpkgs.nixlore.dev>
In-Reply-To: <27707.rc130071375@nixpkgs.nixlore.dev>
References: <27707@nixpkgs.nixlore.dev> <27707.rc130071375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27707#discussion_r130122911
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
>  
>      # Remove unneeded files and libs
>      rm -rf resources/calibre-portable.* \
> -           src/{chardet,cherrypy,html5lib,odf,routes}

Yes, these are not bundled with Calibre anymore.

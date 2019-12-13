From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgpod: drop pygobject2
Date: Fri, 13 Dec 2019 03:42:55 +0000
Message-ID: <75555.rc357474546@nixpkgs.nixlore.dev>
In-Reply-To: <75555.rc357469997@nixpkgs.nixlore.dev>
References: <75555@nixpkgs.nixlore.dev> <75555.rc357469997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75555#discussion_r357474546
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpod/default.nix b/pkgs/development/libraries/libgpod/default.nix
> @@ -23,7 +25,7 @@ in stdenv.mkDerivation rec {
>    dontStrip = true;
>  
>    propagatedBuildInputs = [ glib libxml2 sqlite zlib sg3_utils
> -    gdk-pixbuf taglib libimobiledevice python pygobject2 mutagen ];
> +    gdk-pixbuf taglib libimobiledevice  mutagen ];

but I understand not wanting to shine an expression to a mirror-like finish when you're not very invested in it. I'm with with the current changes.

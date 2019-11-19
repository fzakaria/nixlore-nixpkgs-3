From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] jasper: mark as vulnerable
Date: Tue, 19 Nov 2019 14:11:00 +0000
Message-ID: <73586.rc347943811@nixpkgs.nixlore.dev>
In-Reply-To: <73586.rc347853460@nixpkgs.nixlore.dev>
References: <73586@nixpkgs.nixlore.dev> <73586.rc347853460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73586#discussion_r347943811
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
> @@ -31,11 +31,11 @@ in stdenv.mkDerivation rec {
> [...]
>  
> -  propagatedBuildInputs = [ glib libtiff libjpeg libpng jasper ];
> +  propagatedBuildInputs = [ glib libtiff libjpeg libpng ];
>  
>    mesonFlags = [
>      "-Ddocs=true"
> -    "-Djasper=true"
> +    "-Djasper=false"

Yes, I wrote it that way after reading Gentoo's ebuild but you are right. I will correct it later today.

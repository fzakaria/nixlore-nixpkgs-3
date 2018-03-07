From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.impatience: fix the package and upgrade to version 0.4.5
Date: Wed, 07 Mar 2018 17:34:46 +0000
Message-ID: <36411.rc172922950@nixpkgs.nixlore.dev>
In-Reply-To: <36411.patch.e864675e10cc@nixpkgs.nixlore.dev>
References: <36411@nixpkgs.nixlore.dev> <36411.patch.e864675e10cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36411#discussion_r172922950
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/impatience.nix b/pkgs/desktops/gnome-3/extensions/impatience.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "gnome-shell-impatience-${version}";
> -  version = "6564c21e4caf4a6bc5fe2bf21116d7c15408d494";
> +  version = "version-0.4.5";

This looks like one "version" to many :-) (If not, please add the extra version elsewhere, so the package name does not include the "version" string.)

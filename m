From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Cross compilation fixes (march 2020)
Date: Mon, 16 Mar 2020 18:24:57 +0000
Message-ID: <81858.rc393228582@nixpkgs.nixlore.dev>
In-Reply-To: <81858.rc389360554@nixpkgs.nixlore.dev>
References: <81858@nixpkgs.nixlore.dev> <81858.rc389360554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81858#discussion_r393228582
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -22,7 +22,7 @@ in stdenv.mkDerivation rec {
>    outputs = [ "bin" "dev" "out" ] ++ optional (!stdenv.isDarwin) "devdoc";
>  
>    nativeBuildInputs = [
> -    meson ninja
> +    meson ninja glib

yeah

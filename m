From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Android Cross compilation
Date: Mon, 26 Feb 2018 20:23:37 +0000
Message-ID: <35451.rc170723675@nixpkgs.nixlore.dev>
In-Reply-To: <35451.rc170671857@nixpkgs.nixlore.dev>
References: <35451@nixpkgs.nixlore.dev> <35451.rc170671857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35451#discussion_r170723675
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -35,6 +36,16 @@ stdenv.mkDerivation rec {
> [...]
> +    #"--host=arm"
> +    "--enable-static"
> +    #"--disable-shared"
> +    #"--without-manpages"
> +    #"--without-debug"
> +    #"--without-termlib"
> +    #"--without-ticlib"
> +    "--without-cxx"

It's only important insofar that it functions as a TODO.

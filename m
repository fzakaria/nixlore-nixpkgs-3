From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtermkey: compile with unibilium
Date: Thu, 05 Dec 2019 11:26:34 +0000
Message-ID: <74801.rc354254435@nixpkgs.nixlore.dev>
In-Reply-To: <74801.rc353769350@nixpkgs.nixlore.dev>
References: <74801@nixpkgs.nixlore.dev> <74801.rc353769350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74801#discussion_r354254435
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtermkey/default.nix b/pkgs/development/libraries/libtermkey/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>      ++ stdenv.lib.optional stdenv.isDarwin "LIBTOOL=${libtool}/bin/libtool";
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ libtool ncurses ];
> +  buildInputs = [ libtool ncurses unibilium ];

done

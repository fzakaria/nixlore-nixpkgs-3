From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librecad: add .desktop file and icon
Date: Wed, 24 Apr 2019 08:10:35 +0000
Message-ID: <60008.rc278002367@nixpkgs.nixlore.dev>
In-Reply-To: <60008.patch.2236fe0ab96e@nixpkgs.nixlore.dev>
References: <60008@nixpkgs.nixlore.dev> <60008.patch.2236fe0ab96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60008#discussion_r278002367
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/librecad/default.nix b/pkgs/applications/misc/librecad/default.nix
> @@ -18,8 +18,11 @@ stdenv.mkDerivation rec {
>    qmakeFlags = [ "MUPARSER_DIR=${muparser}" "BOOST_DIR=${boost.dev}" ];
>  
>    installPhase = ''
> -    mkdir -p $out/bin $out/share
> -    cp -R unix/librecad $out/bin

was there a single binary ? the new version just keeps bin/librecad.

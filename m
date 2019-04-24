From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librecad: add .desktop file and icon
Date: Wed, 24 Apr 2019 14:39:20 +0000
Message-ID: <60008.rc278160348@nixpkgs.nixlore.dev>
In-Reply-To: <60008.rc278002367@nixpkgs.nixlore.dev>
References: <60008@nixpkgs.nixlore.dev> <60008.rc278002367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60008#discussion_r278160348
X-GitHub-Login: JohnAZoidberg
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

Yes there was, not sure why they used `-R` before.

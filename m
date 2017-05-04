From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: Enable darwin build
Date: Thu, 04 May 2017 20:51:19 +0000
Message-ID: <25219.rc114884577@nixpkgs.nixlore.dev>
In-Reply-To: <25219.rc113303477@nixpkgs.nixlore.dev>
References: <25219@nixpkgs.nixlore.dev> <25219.rc113303477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25219#discussion_r114884577
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
> @@ -147,6 +149,6 @@ stdenv.mkDerivation rec {
>      homepage = http://opencv.org/;
>      license = stdenv.lib.licenses.bsd3;
>      maintainers = with stdenv.lib.maintainers; [viric flosse mdaiter];
> -    platforms = with stdenv.lib.platforms; linux;
> +    platforms = with stdenv.lib.platforms; [ linux darwin ];

Pushed your suggestions.

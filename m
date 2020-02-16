From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: 0.30.8 -> 0.42.32-testing
Date: Sun, 16 Feb 2020 08:44:38 +0000
Message-ID: <80222.rc379885761@nixpkgs.nixlore.dev>
In-Reply-To: <80222.rc379885029@nixpkgs.nixlore.dev>
References: <80222@nixpkgs.nixlore.dev> <80222.rc379885029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80222#discussion_r379885761
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moolticute/default.nix b/pkgs/applications/misc/moolticute/default.nix
> @@ -1,36 +1,44 @@
> [...]
> +, qmake
> +, qtbase
> +, qttools
> +, qtwebsockets
>  }:
>  
> -stdenv.mkDerivation rec {
> +mkDerivation rec {

right! thanks. I wish it was called `mkQtDerivation` https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-526649894

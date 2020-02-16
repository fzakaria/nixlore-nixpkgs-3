From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: 0.30.8 -> 0.42.32-testing
Date: Sun, 16 Feb 2020 08:32:17 +0000
Message-ID: <80222.rc379885029@nixpkgs.nixlore.dev>
In-Reply-To: <80222.patch.796328867782@nixpkgs.nixlore.dev>
References: <80222@nixpkgs.nixlore.dev> <80222.patch.796328867782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80222#discussion_r379885029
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

have I missed something, is this new official mkDerivation style?

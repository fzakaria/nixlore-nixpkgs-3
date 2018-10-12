From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Fri, 12 Oct 2018 22:39:28 +0000
Message-ID: <43133.rc224931824@nixpkgs.nixlore.dev>
In-Reply-To: <43133.rc224902011@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.rc224902011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r224931824
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/signond/default.nix b/pkgs/development/libraries/signond/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitLab, pkgconfig, qmake, qtbase, qttools, libproxy, doxygen, graphviz }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "signond";
> +  version = "8.60";
> +
> +  name = "${pname}-${version}";
> +

hah el español

How about, which appropriate outputs for a split package?

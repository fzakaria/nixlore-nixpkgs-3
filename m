From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate.mate-session-manager: 1.22.2 -> 1.22.3
Date: Fri, 13 Dec 2019 22:16:41 +0000
Message-ID: <75616.rc357854448@nixpkgs.nixlore.dev>
In-Reply-To: <75616.patch.c0088a657f8a@nixpkgs.nixlore.dev>
References: <75616@nixpkgs.nixlore.dev> <75616.patch.c0088a657f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75616#discussion_r357854448
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-session-manager/default.nix b/pkgs/desktops/mate/mate-session-manager/default.nix
> @@ -5,11 +5,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mate-session-manager";
> -  version = "1.22.2";
> +  version = "1.22.3";
>  
>    src = fetchurl {
>      url = "http://pub.mate-desktop.org/releases/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";

this redirected me to https://pub.mate-desktop.org/. can you use https?

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.09.02 -> 6.10.00
Date: Sat, 24 Jun 2017 10:52:06 +0000
Message-ID: <26795.rc123875190@nixpkgs.nixlore.dev>
In-Reply-To: <26795.patch.ada12f46dc3c@nixpkgs.nixlore.dev>
References: <26795@nixpkgs.nixlore.dev> <26795.patch.ada12f46dc3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26795#discussion_r123875190
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -38,6 +34,7 @@ stdenv.mkDerivation rec {
>      "-Drpath=ON"
>      "-DCMAKE_INSTALL_LIBDIR=lib"
>      "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +    "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks"

is it intended to this by default on all platforms?

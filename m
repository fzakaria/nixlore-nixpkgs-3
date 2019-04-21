From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sun, 21 Apr 2019 18:42:29 +0000
Message-ID: <55422.rc277177795@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.b5458aadc6bf@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.b5458aadc6bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r277177795
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jsoncpp/default.nix b/pkgs/development/libraries/jsoncpp/default.nix
> @@ -36,13 +33,14 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [
>      "-DBUILD_SHARED_LIBS=ON"
>      "-DBUILD_STATIC_LIBS=OFF"
> +    "-DJSONCPP_WITH_CMAKE_PACKAGE=ON"

What is this CMake flag for?

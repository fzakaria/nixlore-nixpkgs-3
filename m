From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Thu, 08 Aug 2019 00:05:50 +0000
Message-ID: <65222.rc311810594@nixpkgs.nixlore.dev>
In-Reply-To: <65222.patch.329a88efa781@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.patch.329a88efa781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r311810594
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdbi-drivers/default.nix b/pkgs/development/libraries/libdbi-drivers/default.nix
> @@ -28,8 +28,8 @@ stdenv.mkDerivation rec {
>      "--with-dbi-libdir=${libdbi}/lib"
>    ] ++ optionals (mysql != null) [

-> `(libmysql != null)`

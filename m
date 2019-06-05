From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelldap: init at 1.4.0
Date: Wed, 05 Jun 2019 23:56:54 +0000
Message-ID: <56933.rc290979027@nixpkgs.nixlore.dev>
In-Reply-To: <56933.rc288088057@nixpkgs.nixlore.dev>
References: <56933@nixpkgs.nixlore.dev> <56933.rc288088057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56933#discussion_r290979027
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shelldap/default.nix b/pkgs/tools/misc/shelldap/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchurl, perlPackages }:
> +perlPackages.buildPerlPackage rec {
> +  name = "shelldap-${version}";
> +  version = "1.4.0";
> +  src = fetchurl {

So I guess I shouldn't change it right?

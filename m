From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Named Data Networking (NDN) Tools
Date: Thu, 29 Jun 2017 18:39:03 +0000
Message-ID: <26923.rc124880930@nixpkgs.nixlore.dev>
In-Reply-To: <26923.rc124733762@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev> <26923.rc124733762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923#discussion_r124880930
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/named-data/repo-ng/default.nix b/pkgs/tools/networking/named-data/repo-ng/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, fetchgit, openssl, doxygen, boost, sqlite, pkgconfig,
> +  python, pythonPackages, libpcap, ndn-cxx }:
> +let
> +  version = "2b7b83";
> +in
> +stdenv.mkDerivation {
> +  name = "ndn-tools-0.1-${version}";

What a mistake! Thanks.

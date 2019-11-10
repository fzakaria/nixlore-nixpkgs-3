From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndn-cpp: new pkg
Date: Sun, 10 Nov 2019 16:05:28 +0000
Message-ID: <48760.rc344500267@nixpkgs.nixlore.dev>
In-Reply-To: <48760.rc273580305@nixpkgs.nixlore.dev>
References: <48760@nixpkgs.nixlore.dev> <48760.rc273580305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48760#discussion_r344500267
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndn-cpp/default.nix b/pkgs/development/libraries/ndn-cpp/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, openssl, doxygen, zlib, pkgconfig, protobuf }:
> +let
> +  version = "v0.15";
> +in
> +stdenv.mkDerivation {
> +  name = "ndn-cpp-${version}";

0.17 is now out. @sjmackenzie are you still interested in packaging this?

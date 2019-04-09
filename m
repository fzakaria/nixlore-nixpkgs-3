From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndn-cpp: new pkg
Date: Tue, 09 Apr 2019 16:37:11 +0000
Message-ID: <48760.rc273580941@nixpkgs.nixlore.dev>
In-Reply-To: <48760.patch.38a036520b1b@nixpkgs.nixlore.dev>
References: <48760@nixpkgs.nixlore.dev> <48760.patch.38a036520b1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48760#discussion_r273580941
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndn-cpp/default.nix b/pkgs/development/libraries/ndn-cpp/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, openssl, doxygen, zlib, pkgconfig, protobuf }:
> +let
> +  version = "v0.15";

Please bump version to 0.16.

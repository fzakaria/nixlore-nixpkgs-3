From: "vyorkin" <vyorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdlib: init at 1.4.0
Date: Sat, 13 Jul 2019 12:41:39 +0000
Message-ID: <64685.rc303204113@nixpkgs.nixlore.dev>
In-Reply-To: <64685.rc303203988@nixpkgs.nixlore.dev>
References: <64685@nixpkgs.nixlore.dev> <64685.rc303203988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64685#discussion_r303204113
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
> @@ -0,0 +1,23 @@
> +{ fetchFromGitHub, gperf, openssl, readline, zlib, cmake, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.4.0";
> +  pname = "tdlib-${version}";

Thank you!

From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pforth: init at 28
Date: Wed, 24 Apr 2019 02:43:17 +0000
Message-ID: <59963.rc277937924@nixpkgs.nixlore.dev>
In-Reply-To: <59963.rc277442548@nixpkgs.nixlore.dev>
References: <59963@nixpkgs.nixlore.dev> <59963.rc277442548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59963#discussion_r277937924
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pforth/default.nix b/pkgs/development/compilers/pforth/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  version = "28";
> +  name = "pforth-${version}";

Done

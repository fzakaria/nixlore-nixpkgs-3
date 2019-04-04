From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Thu, 04 Apr 2019 15:57:38 +0000
Message-ID: <58960.rc272250551@nixpkgs.nixlore.dev>
In-Reply-To: <58960.rc272225499@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev> <58960.rc272225499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#discussion_r272250551
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/crumbs/default.nix b/pkgs/applications/misc/crumbs/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub, automake, autoconf, gzip, ruby, bash }:
> +
> +stdenv.mkDerivation rec {
> +  name = "crumbs";

my commit replacing `name` with `pname` seems to have failed the package listing tests. Is there some thing I'm missing?

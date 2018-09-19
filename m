From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Wed, 19 Sep 2018 01:31:27 +0000
Message-ID: <46753.rc218644082@nixpkgs.nixlore.dev>
In-Reply-To: <46753.rc218340099@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev> <46753.rc218340099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#discussion_r218644082
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openspin/default.nix b/pkgs/development/compilers/openspin/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "openspin-${version}";
> +  version = "2018-02-26";

Gotcha - I already had that in the name field and was asked to remove it.  I'll re-add it to the version instead.

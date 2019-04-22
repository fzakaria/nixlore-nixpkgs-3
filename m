From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pforth: init at 28
Date: Mon, 22 Apr 2019 21:22:57 +0000
Message-ID: <59963.rc277442548@nixpkgs.nixlore.dev>
In-Reply-To: <59963.patch.1ae5e2775187@nixpkgs.nixlore.dev>
References: <59963@nixpkgs.nixlore.dev> <59963.patch.1ae5e2775187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59963#discussion_r277442548
X-GitHub-Login: infinisil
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

Use `pname = "pforth"` instead.

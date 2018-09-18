From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Tue, 18 Sep 2018 08:31:00 +0000
Message-ID: <46753.rc218340936@nixpkgs.nixlore.dev>
In-Reply-To: <46753.rc217922690@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev> <46753.rc217922690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#discussion_r218340936
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openspin/default.nix b/pkgs/development/compilers/openspin/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "openspin-unstable-${version}";

Actually, this is part of the package naming policy: https://nixos.org/nixpkgs/manual/#sec-package-naming

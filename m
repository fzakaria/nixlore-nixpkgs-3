From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: init at unstable-2019-05-11
Date: Mon, 06 May 2019 20:39:42 +0000
Message-ID: <60747.rc281350776@nixpkgs.nixlore.dev>
In-Reply-To: <60747.r234189920@nixpkgs.nixlore.dev>
References: <60747@nixpkgs.nixlore.dev> <60747.r234189920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60747#discussion_r281350776
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/chatterino2/default.nix b/pkgs/applications/networking/irc/chatterino2/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, pkgconfig, fetchFromGitHub, qtbase, qtsvg, qtmultimedia, qmake, boost, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "chatterino2";
> +  version = "2.0.4";
> +  name = "${pname}-${version}";

This is taken care of automatically so you can omit

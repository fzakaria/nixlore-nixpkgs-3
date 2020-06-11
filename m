From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Thu, 11 Jun 2020 06:22:47 +0000
Message-ID: <88940.rc438566726@nixpkgs.nixlore.dev>
In-Reply-To: <88940.rc438446256@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev> <88940.rc438446256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#discussion_r438566726
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/convos/default.nix b/pkgs/applications/networking/irc/convos/default.nix
> @@ -0,0 +1,61 @@
> +{ stdenv, fetchFromGitHub, perl, perlPackages, shortenPerlShebang, makeWrapper }:
> +
> +with stdenv.lib;
> +
> +perlPackages.buildPerlPackage rec {
> +  pname = "convos";
> +  version = "4.18";

Sure, bumped to 4.19

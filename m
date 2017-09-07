From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Slic3r: 1.2.9 -> 1.3.0-dev
Date: Thu, 07 Sep 2017 21:29:59 +0000
Message-ID: <28958.rc137660456@nixpkgs.nixlore.dev>
In-Reply-To: <28958.rc137632204@nixpkgs.nixlore.dev>
References: <28958@nixpkgs.nixlore.dev> <28958.rc137632204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28958#discussion_r137660456
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slic3r/default.nix b/pkgs/applications/misc/slic3r/default.nix
> @@ -1,22 +1,25 @@
>  { stdenv, fetchgit, perl, makeWrapper, makeDesktopItem
> -, which, perlPackages
> +, which, perlPackages, fetchFromGitHub, boost, linuxHeaders
>  }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.2.9";
> +  version = "1.3.0-dev";

That is true.  I asked upstream, and was told that a current version is recommended over release 1.2.9 for production use

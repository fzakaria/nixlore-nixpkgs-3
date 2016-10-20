From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fastjet, hepmc, yoda, rivet, lhapdf, herwig, pythia, sacrifice, nlojet++
Date: Thu, 20 Oct 2016 19:54:35 +0000
Message-ID: <19666.rc84362974@nixpkgs.nixlore.dev>
In-Reply-To: <19666.patch.b4e3e7b75229@nixpkgs.nixlore.dev>
References: <19666@nixpkgs.nixlore.dev> <19666.patch.b4e3e7b75229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19666#discussion_r84362974
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/rivet/default.nix b/pkgs/development/libraries/physics/rivet/default.nix
> @@ -0,0 +1,73 @@
> +{ stdenv, fetchurl, fastjet, ghostscript, gsl, hepmc, imagemagick, less, python, texlive, yoda, which, makeWrapper }:

we soon want to make python3 default. Could already set python to python2 here?

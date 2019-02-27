From: "hhm0" <hhm0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdimgtools,perlPackages.DataHexdumper: init at 0.3, init at 3.001
Date: Wed, 27 Feb 2019 02:50:37 +0000
Message-ID: <55615.rc260575169@nixpkgs.nixlore.dev>
In-Reply-To: <55615.rc260557472@nixpkgs.nixlore.dev>
References: <55615@nixpkgs.nixlore.dev> <55615.rc260557472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55615#discussion_r260575169
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdimgtools/default.nix b/pkgs/tools/cd-dvd/cdimgtools/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchgit, autoreconfHook, makeWrapper, libdvdcss, libdvdread, perl, perlPackages, asciidoc, xmlto, sourceHighlight, docbook_xsl, docbook_xml_dtd_45 }:
> +stdenv.mkDerivation rec {
> +  name = "cdimgtools-${version}";
> +  version = "0.3";
> +
> +  src = fetchgit {

done :-) thanks!

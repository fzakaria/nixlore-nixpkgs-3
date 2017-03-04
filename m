From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logcheck: 1.3.17 -> 1.3.18
Date: Sat, 04 Mar 2017 11:40:46 +0000
Message-ID: <23317.rc104286382@nixpkgs.nixlore.dev>
In-Reply-To: <23317.rc103929210@nixpkgs.nixlore.dev>
References: <23317@nixpkgs.nixlore.dev> <23317.rc103929210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23317#discussion_r104286382
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/logcheck/default.nix b/pkgs/tools/system/logcheck/default.nix
> @@ -1,13 +1,12 @@
>  { stdenv, fetchurl, lockfileProgs, perl, mimeConstruct }:
>  
>  stdenv.mkDerivation rec {
> -  _name   = "logcheck";
> -  version = "1.3.17";
> -  name    = "${_name}-${version}";
> +  version = "1.3.18";
> +  name    = "logcheck_${version}";

Debian always uses _ to desperate program name, version and architecture in file names. Even for the original source tarballs they provide.

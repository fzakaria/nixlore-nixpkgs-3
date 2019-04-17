From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] journalwatch: fix broken package, general maintenance
Date: Wed, 17 Apr 2019 20:58:39 +0000
Message-ID: <59424.rc276431158@nixpkgs.nixlore.dev>
In-Reply-To: <59424.rc275157635@nixpkgs.nixlore.dev>
References: <59424@nixpkgs.nixlore.dev> <59424.rc275157635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59424#discussion_r276431158
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/journalwatch/default.nix b/pkgs/tools/system/journalwatch/default.nix
> @@ -1,15 +1,16 @@
> -{ stdenv, buildPythonPackage, fetchurl, pythonOlder, systemd, pytest }:
> +{ stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder, systemd, pytest }:
>  
>  buildPythonPackage rec {
>    pname = "journalwatch";
>    name = "${pname}-${version}";

Good point, adressed.

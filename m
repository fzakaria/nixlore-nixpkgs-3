From: "Hinidu" <Hinidu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unity3D: 5.6.1 -> 2017.4.10
Date: Thu, 18 Oct 2018 13:25:53 +0000
Message-ID: <48643.rc226302681@nixpkgs.nixlore.dev>
In-Reply-To: <48643.rc226301512@nixpkgs.nixlore.dev>
References: <48643@nixpkgs.nixlore.dev> <48643.rc226301512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48643#discussion_r226302681
X-GitHub-Login: Hinidu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unity3d/default.nix b/pkgs/development/tools/unity3d/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchurl, makeWrapper, file, getopt
> +{ stdenv, lib, fetchurl, makeWrapper, coreutils, file, getopt, gnugrep, gnused

Should I specify them in nativeBuildInputs?

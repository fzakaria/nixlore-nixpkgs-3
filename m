From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdfview: init at 2.14
Date: Tue, 22 Aug 2017 21:47:26 +0000
Message-ID: <28455.rc134610485@nixpkgs.nixlore.dev>
In-Reply-To: <28455.patch.8b8e363979d0@nixpkgs.nixlore.dev>
References: <28455@nixpkgs.nixlore.dev> <28455.patch.8b8e363979d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28455#discussion_r134610485
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdfjava/default.nix b/pkgs/tools/misc/hdfjava/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, cmake, javac }:
> +
> +stdenv.mkDerivation rec {
> +  name = "hdf-java";

The version needs to be part of `name`

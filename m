From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: init at 0.8.1
Date: Mon, 14 Nov 2016 20:27:59 +0000
Message-ID: <20386.rc87885581@nixpkgs.nixlore.dev>
In-Reply-To: <20386.rc87885526@nixpkgs.nixlore.dev>
References: <20386@nixpkgs.nixlore.dev> <20386.rc87885526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20386#discussion_r87885581
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/magic-wormhole/default.nix b/pkgs/tools/misc/magic-wormhole/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl, buildPythonApplication, pythonPackages }:
> +
> +with stdenv.lib;
> +
> +buildPythonApplication rec {

since `buildPythonApplication` is part of the `pythonPackages` set.

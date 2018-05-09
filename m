From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geant4: v10.0.2 -> v10.4.1, define datasets seperately, add dependencies for enableInventor
Date: Wed, 09 May 2018 14:16:22 +0000
Message-ID: <39514.rc187054839@nixpkgs.nixlore.dev>
In-Reply-To: <39514.patch.024efc950923@nixpkgs.nixlore.dev>
References: <39514@nixpkgs.nixlore.dev> <39514.patch.024efc950923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39514#discussion_r187054839
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/datasets.nix b/pkgs/development/libraries/physics/geant4/datasets.nix
> @@ -0,0 +1,103 @@
> +{ stdenv, fetchurl, writeTextFile }:

don't need ```writeTextFile```

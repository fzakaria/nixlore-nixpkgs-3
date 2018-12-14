From: "olafurpg" <olafurpg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: init at 0.3.2
Date: Fri, 14 Dec 2018 16:43:12 +0000
Message-ID: <51988.rc241817446@nixpkgs.nixlore.dev>
In-Reply-To: <51988.patch.4dc6d3ff47c4@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev> <51988.patch.4dc6d3ff47c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988#discussion_r241817446
X-GitHub-Login: olafurpg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/metals/default.nix b/pkgs/development/tools/metals/default.nix
> @@ -0,0 +1,52 @@
> +{ stdenv, lib, fetchurl, coursier, jdk, jre, makeWrapper }:
> +
> +let
> +  baseName = "metals";
> +  version = "0.3.1";

v0.3.2 is out. Once this PR is merged we can update our release process (https://github.com/scalameta/metals/blob/master/RELEASING.md) to make sure this nix installation stays up-to-date.

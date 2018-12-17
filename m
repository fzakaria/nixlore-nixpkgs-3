From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: init at 0.3.2
Date: Mon, 17 Dec 2018 04:19:06 +0000
Message-ID: <51988.rc242022537@nixpkgs.nixlore.dev>
In-Reply-To: <51988.rc241817446@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev> <51988.rc241817446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988#discussion_r242022537
X-GitHub-Login: ceedubs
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

I updated to 0.3.2 a few days ago. I know that there was a 0.3.3 patch, but I'm not sure whether I should update this PR or if it's easier to get it merged if we freeze it and submit updates in future PRs.

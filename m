From: "olafurpg" <olafurpg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: init at 0.3.2
Date: Mon, 17 Dec 2018 09:09:57 +0000
Message-ID: <51988.rc242068479@nixpkgs.nixlore.dev>
In-Reply-To: <51988.rc241817446@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev> <51988.rc241817446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988#discussion_r242068479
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

Updating in separate PR sounds good 👍 I've already updated our release checklist to bump up the version/outputHash here https://github.com/scalameta/metals/blob/master/RELEASING.md

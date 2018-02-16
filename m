From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update and introduce Godot and godot_headers
Date: Fri, 16 Feb 2018 21:23:30 +0000
Message-ID: <34971.rc168873518@nixpkgs.nixlore.dev>
In-Reply-To: <34971.patch.d1d320f49354@nixpkgs.nixlore.dev>
References: <34971@nixpkgs.nixlore.dev> <34971.patch.d1d320f49354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34971#discussion_r168873518
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/godot_headers/default.nix b/pkgs/development/libraries/godot_headers/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub }:
> +stdenv.mkDerivation rec {
> +  name = "godot_headers";
> +  version = "51bca3bf5d917341f3e15076c5a9191f8a5118ae";

Please provide a valid version string; see e.g. `parseDrvName`. It's common to use the rev date for unreleased versions.

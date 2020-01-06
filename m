From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trenchbroom: init at 2019.6
Date: Mon, 06 Jan 2020 13:14:54 +0000
Message-ID: <76607.rc363287832@nixpkgs.nixlore.dev>
In-Reply-To: <76607.patch.9a129f47430a@nixpkgs.nixlore.dev>
References: <76607@nixpkgs.nixlore.dev> <76607.patch.9a129f47430a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76607#discussion_r363287832
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/trenchbroom/default.nix b/pkgs/applications/misc/trenchbroom/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchgit, lib, git, wxGTK31, cmake, mesa, mesa_glu, freeimage, freetype, pandoc, libX11 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "TrenchBroom";
> +  version = "2019.6";
> +
> +  src = fetchgit {

use `fetchFromGitHub`

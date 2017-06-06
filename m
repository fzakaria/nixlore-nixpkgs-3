From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilix: init at 1.5.8
Date: Tue, 06 Jun 2017 12:46:36 +0000
Message-ID: <26349.rc120348019@nixpkgs.nixlore.dev>
In-Reply-To: <26349.patch.54b23e605c33@nixpkgs.nixlore.dev>
References: <26349@nixpkgs.nixlore.dev> <26349.patch.54b23e605c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26349#discussion_r120348019
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tilix/default.nix b/pkgs/applications/misc/tilix/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, gsettings_desktop_schemas, libsecret, desktop_file_utils, gettext, gtkd
> +, perlPackages, wrapGAppsHook, xdg_utils }:
> +
> +stdenv.mkDerivation rec {
> +  name = "tilix-${version}";
> +  version = "1.5.8";
> +
> +  src = fetchurl {

fetchFromGitHub

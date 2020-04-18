From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ausweisapp2: init at 1.20.0
Date: Sat, 18 Apr 2020 12:44:09 +0000
Message-ID: <81210.rc410693382@nixpkgs.nixlore.dev>
In-Reply-To: <81210.rc400983654@nixpkgs.nixlore.dev>
References: <81210@nixpkgs.nixlore.dev> <81210.rc400983654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81210#discussion_r410693382
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ausweisapp2/default.nix b/pkgs/applications/misc/ausweisapp2/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, mkDerivation, fetchFromGitHub, cmake, pkgconfig, pcsclite, qtsvg, qttools, qtwebsockets
> +, qtquickcontrols2, qtgraphicaleffects }:
> +
> +mkDerivation rec {
> +  pname = "ausweisapp2";

Right, the changed casing also bothers me with many Python packages, so let's keep it equal.

Pushed a new version with the correct name.

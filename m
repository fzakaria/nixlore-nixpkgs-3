From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lobster: init
Date: Wed, 10 Apr 2019 11:37:10 +0000
Message-ID: <59128.rc273913860@nixpkgs.nixlore.dev>
In-Reply-To: <59128.patch.f60890d7b3db@nixpkgs.nixlore.dev>
References: <59128@nixpkgs.nixlore.dev> <59128.patch.f60890d7b3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59128#discussion_r273913860
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lobster/default.nix b/pkgs/development/interpreters/lobster/default.nix
> @@ -0,0 +1,47 @@
> +{stdenv, fetchFromGitHub, cmake, libGL, libX11, libXext
> +, cf-private, Cocoa, AudioToolbox, OpenGL, Foundation, ForceFeedback
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "lobster-${version}";
> +  version = "2019-04-07-git";

We usually go with something like "unstable-2019-04-07"

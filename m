From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added 'An Anarchist FAQ' (AFAQ) package.
Date: Thu, 28 Dec 2017 21:31:21 +0000
Message-ID: <33141.rc159001360@nixpkgs.nixlore.dev>
In-Reply-To: <33141.rc158982381@nixpkgs.nixlore.dev>
References: <33141@nixpkgs.nixlore.dev> <33141.rc158982381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33141#discussion_r159001360
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/anarchism/default.nix b/pkgs/misc/anarchism/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "anarchism-${version}";

Context: https://lists.debian.org/debian-devel/1999/03/msg01628.html

Including this package in Debian has been a mistake that I would not like to see repeated here. Software distributions are not a proper place for political debate: accepting this package would set a precedent to accept other similar packages, including those that manifest political viewpoints from the opposite side of the spectrum.

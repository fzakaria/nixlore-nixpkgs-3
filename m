From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyfecvpn: init
Date: Mon, 18 Nov 2019 16:25:42 +0000
Message-ID: <72284.rc347478212@nixpkgs.nixlore.dev>
In-Reply-To: <72284.rc347165972@nixpkgs.nixlore.dev>
References: <72284@nixpkgs.nixlore.dev> <72284.rc347165972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72284#discussion_r347478212
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinyfecvpn/default.nix b/pkgs/tools/networking/tinyfecvpn/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, pkgconfig }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tinyfecvpn";
> +  version = "master";

I changed it to the stable version

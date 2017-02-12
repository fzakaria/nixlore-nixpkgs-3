From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] worker: init at 3.8.5
Date: Sun, 12 Feb 2017 23:03:24 +0000
Message-ID: <22716.rc100707562@nixpkgs.nixlore.dev>
In-Reply-To: <22716.rc100706819@nixpkgs.nixlore.dev>
References: <22716@nixpkgs.nixlore.dev> <22716.rc100706819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22716#discussion_r100707562
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/worker/default.nix b/pkgs/applications/misc/worker/default.nix
> @@ -0,0 +1,20 @@
> +{pkgs, stdenv, xorg, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "worker";
> +  version = "3.8.5";
> +
> +src = fetchurl {

Indented, hopefully to what it should be now

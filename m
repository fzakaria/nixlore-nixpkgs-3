From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rhvoice: init at 0.5
Date: Sat, 23 Dec 2017 09:01:52 +0000
Message-ID: <32979.rc158579404@nixpkgs.nixlore.dev>
In-Reply-To: <32979.rc158562655@nixpkgs.nixlore.dev>
References: <32979@nixpkgs.nixlore.dev> <32979.rc158562655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32979#discussion_r158579404
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rhvoice/default.nix b/pkgs/applications/audio/rhvoice/default.nix
> @@ -0,0 +1,62 @@
> +{ stdenv, lib, pkgconfig, fetchFromGitHub, scons, python, glibmm, libao
> +}:
> +
> +with lib;
> +stdenv.mkDerivation rec {
> +  name = "rhvoice";
> +  #version = "2017-09-24";

Removed.
I hope to update to that version soon though, 0.5 is several years old.

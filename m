From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aview: new at 1.3.0rc1-debian4
Date: Tue, 22 Sep 2020 18:53:14 +0000
Message-ID: <77711.rc492962223@nixpkgs.nixlore.dev>
In-Reply-To: <77711.rc383023957@nixpkgs.nixlore.dev>
References: <77711@nixpkgs.nixlore.dev> <77711.rc383023957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77711#discussion_r492962223
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/aview/default.nix b/pkgs/applications/graphics/aview/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub, aalib, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "aview";
> +  version = "1.3.0rc1-debian4";
> +
> +  src = fetchFromGitHub {

The project is dead and requires debian's patches to be applied -- which is the only thing I did: https://github.com/deepfire/aview/commits/master

You're right about patches though, @doronbehar, that'd be the better option.

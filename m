From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: 3.2.9 -> 3.4.1
Date: Mon, 23 Jan 2017 10:56:58 +0000
Message-ID: <22050.rc97294033@nixpkgs.nixlore.dev>
In-Reply-To: <22050.patch.a387a0f1717a@nixpkgs.nixlore.dev>
References: <22050@nixpkgs.nixlore.dev> <22050.patch.a387a0f1717a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22050#discussion_r97294033
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/default.nix b/pkgs/servers/nosql/mongodb/default.nix
> @@ -43,21 +43,15 @@ in stdenv.mkDerivation rec {
> [...]
>    patches =
>      [
> -      # When not building with the system valgrind, the build should use the
> -      # vendored header file - regardless of whether or not we're using the system
> -      # tcmalloc - so we need to lift the include path manipulation out of the
> -      # conditional.
> -      ./valgrind-include.patch
> -

Patch removed because it is included in the source.

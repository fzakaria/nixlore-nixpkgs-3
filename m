From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycdb: init at 0.7.8
Date: Sun, 08 Mar 2020 15:40:03 +0000
Message-ID: <55279.rc389380633@nixpkgs.nixlore.dev>
In-Reply-To: <55279.rc363060351@nixpkgs.nixlore.dev>
References: <55279@nixpkgs.nixlore.dev> <55279.rc363060351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55279#discussion_r389380633
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tinycdb/default.nix b/pkgs/development/libraries/tinycdb/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, lib, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "tinycdb-${version}";

Done.

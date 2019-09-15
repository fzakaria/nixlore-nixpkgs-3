From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin: fix build
Date: Sun, 15 Sep 2019 18:24:23 +0000
Message-ID: <68718.rc324475059@nixpkgs.nixlore.dev>
In-Reply-To: <68718.rc324470768@nixpkgs.nixlore.dev>
References: <68718@nixpkgs.nixlore.dev> <68718.rc324470768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68718#discussion_r324475059
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pgadmin/default.nix b/pkgs/applications/misc/pgadmin/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, fetchpatch, postgresql, wxGTK, libxml2, libxslt, openssl, zlib, makeDesktopItem }:
> +{ stdenv, fetchurl, fetchpatch, postgresql, wxGTK, libxml2, libxslt, openssl_1_0_2, zlib, makeDesktopItem }:

good suggestion, not sure why i didn't do it this way.... think it was just easier to test with the expression open.

Applied :)

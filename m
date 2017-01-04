From: "polyrod" <polyrod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chase: init at 0.5.2
Date: Wed, 04 Jan 2017 09:01:09 +0000
Message-ID: <21590.rc94547681@nixpkgs.nixlore.dev>
In-Reply-To: <21590.rc94502088@nixpkgs.nixlore.dev>
References: <21590@nixpkgs.nixlore.dev> <21590.rc94502088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21590#discussion_r94547681
X-GitHub-Login: polyrod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/chase/default.nix b/pkgs/tools/system/chase/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl ,pkgconfig, libatomic_ops , boehmgc }:
> +
> +stdenv.mkDerivation rec {
> +  name = "chase_0.5.2";

The file on the debian repo seperates name and version with a "_" , so i used it .
Thank you.

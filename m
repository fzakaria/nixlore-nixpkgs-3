From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] routino: init at 3.2
Date: Thu, 28 Sep 2017 12:26:11 +0000
Message-ID: <29755.rc141602531@nixpkgs.nixlore.dev>
In-Reply-To: <29755.patch.0395a0d10bd1@nixpkgs.nixlore.dev>
References: <29755@nixpkgs.nixlore.dev> <29755.patch.0395a0d10bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29755#discussion_r141602531
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/routino/default.nix b/pkgs/tools/misc/routino/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchsvn, perl, zlib, bzip2 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "Routino-${version}";
> +  version = "3.2";
> +
> +  src = fetchsvn {
> +    url = "http://routino.org/svn/trunk/";

Why not http://routino.org/download/routino-3.2.tgz ?

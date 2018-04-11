From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap: 4r8p3 -> 4r8p10
Date: Wed, 11 Apr 2018 10:44:20 +0000
Message-ID: <38754.rc180709990@nixpkgs.nixlore.dev>
In-Reply-To: <38754.patch.6dc287802a9c@nixpkgs.nixlore.dev>
References: <38754@nixpkgs.nixlore.dev> <38754.patch.6dc287802a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38754#discussion_r180709990
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -1,37 +1,81 @@
> [...]
> +  pkgVer = "2018_01_15-13_02";
> +  name = "${pname}-${version}";
>  
>    src = fetchurl {
> -    url = "ftp://ftp.gap-system.org/pub/gap/gap48/tar.gz/${baseName}${version}_${pkgVer}.tar.gz";
> -    sha256 = "1rmb0lj43avv456sjwb7ia3y0wwk5shlqylpkdwnnqpjnvjbnzv6";
> +    # https://www.gap-system.org/Releases/
> +    # newer versions (4.9.0) are available, but still considered beta (https://github.com/gap-system/gap/wiki/GAP-4.9-release-notes)

If you change anything else, this comment should probably go up near the version declaration.

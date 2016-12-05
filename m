From: "dbrock" <dbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urbit: 2016-06-02 -> 0.4
Date: Mon, 05 Dec 2016 13:03:45 +0000
Message-ID: <20922.rc90859818@nixpkgs.nixlore.dev>
In-Reply-To: <20922.rc90858987@nixpkgs.nixlore.dev>
References: <20922@nixpkgs.nixlore.dev> <20922.rc90858987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20922#discussion_r90859818
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
> @@ -1,21 +1,21 @@
> [...]
> -  cmake, re2c, libtool, ncurses, perl, zlib, python2 }:
> +  cmake, re2c, libtool, ncurses, perl, zlib, python2, curl }:
>  
>  stdenv.mkDerivation rec {
>  
>    name = "urbit-${version}";
> -  version = "2016-06-02";
> +  version = "2016-11-01";

Thanks!

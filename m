From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sat, 23 Nov 2019 17:42:18 +0000
Message-ID: <73570.rc349881991@nixpkgs.nixlore.dev>
In-Reply-To: <73570.rc349881771@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev> <73570.rc349881771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#discussion_r349881991
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/bs-platform-62.nix b/pkgs/development/compilers/bs-platform/bs-platform-62.nix
> @@ -0,0 +1,52 @@
> +{ stdenv, fetchgit, ninja, nodejs, python35 }:
> +let
> +  version = "6.2.1";
> +  ocaml-version = "4.06.1";
> +  src = fetchgit {
> +    url = "https://github.com/BuckleScript/bucklescript";
> +    rev = "59357b7a2a5063718a385438e5cb0de7bd3b5398";
> +    sha256 = "03qcdgqqybxlby6drmgnjx48mp4c1i2nxihqj3qfclkr2lmk0i1m";

Would be interested to know if it's possible to install from the tar archive e.g. https://github.com/BuckleScript/bucklescript/archive/6.2.1.tar.gz

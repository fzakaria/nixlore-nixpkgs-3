From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 0.20.2 -> 1.0.0
Date: Tue, 24 Sep 2019 15:39:14 +0000
Message-ID: <69362.rc327689085@nixpkgs.nixlore.dev>
In-Reply-To: <69362.patch.8fcbbc94ef2c@nixpkgs.nixlore.dev>
References: <69362@nixpkgs.nixlore.dev> <69362.patch.8fcbbc94ef2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69362#discussion_r327689085
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>    #    as part of building it, so it cannot be read-only
>  
>    checkInputs = [
> -    nodejs-slim-11_x tzdata coreutils
> +    nodejs-slim tzdata coreutils

Node 11.x is EOL (#69008), so I switched to current LTS.

From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket, racket-minimal: 7.1 -> 7.2
Date: Mon, 04 Feb 2019 02:24:01 +0000
Message-ID: <54994.rc253335552@nixpkgs.nixlore.dev>
In-Reply-To: <54994.patch.085797a86884@nixpkgs.nixlore.dev>
References: <54994@nixpkgs.nixlore.dev> <54994.patch.085797a86884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54994#discussion_r253335552
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
> @@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = ''
>      unset AR
> -    for f in src/configure src/racket/src/string.c; do
> +    for f in src/lt/configure src/cs/c/configure src/racket/src/string.c; do

Racket was updated in https://github.com/NixOS/nixpkgs/pull/54971, but this change is valid

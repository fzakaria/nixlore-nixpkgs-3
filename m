From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.topkg: refactoring
Date: Fri, 15 Dec 2017 17:33:36 +0000
Message-ID: <32680.rc157257239@nixpkgs.nixlore.dev>
In-Reply-To: <32680.rc157093005@nixpkgs.nixlore.dev>
References: <32680@nixpkgs.nixlore.dev> <32680.rc157093005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32680#discussion_r157257239
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/topkg/default.nix b/pkgs/development/ocaml-modules/topkg/default.nix
> @@ -13,14 +17,15 @@ stdenv.mkDerivation rec {
>      sha256 = "1slrzbmyp81xhgsfwwqs2d6gxzvqx0gcp34rq00h5iblhcq7myx6";
>    };
>  
> -  nativeBuildInputs = [ opam ];

This should solved later, when the cross-compiling stuff has landed in nixpkgs.

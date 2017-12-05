From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gerbil
Date: Tue, 05 Dec 2017 10:32:15 +0000
Message-ID: <32329.rc154904391@nixpkgs.nixlore.dev>
In-Reply-To: <32329.patch.d75594e2d7f9@nixpkgs.nixlore.dev>
References: <32329@nixpkgs.nixlore.dev> <32329.patch.d75594e2d7f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32329#discussion_r154904391
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/default.nix b/pkgs/development/compilers/gambit/default.nix
> @@ -4,13 +4,13 @@
>  
>  stdenv.mkDerivation rec {
>    name    = "gambit-${version}";
> -  version = "4.8.8-300db59";
> +  version = "4.8.8-415-g29ed48bb";

We need actually numbers instead of git hashes, since hashes cannot be ordered by `nix-env`. 
Can you switch to date of commit instead of a concrete git hash here?

From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil
Date: Thu, 09 Aug 2018 22:51:07 +0000
Message-ID: <44847.rc209102395@nixpkgs.nixlore.dev>
In-Reply-To: <44847.rc209099048@nixpkgs.nixlore.dev>
References: <44847@nixpkgs.nixlore.dev> <44847.rc209099048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44847#discussion_r209102395
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/default.nix b/pkgs/development/compilers/gambit/default.nix
> @@ -2,6 +2,7 @@
>  
>  callPackage ./build.nix {
>    version = "4.8.9";
> +  git-version = "v${version}";

Oops. Thanks a lot! Fixed.

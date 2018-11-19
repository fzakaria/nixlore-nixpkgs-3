From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update gambit and gerbil to new upstream releases
Date: Mon, 19 Nov 2018 17:13:13 +0000
Message-ID: <50741.rc234706308@nixpkgs.nixlore.dev>
In-Reply-To: <50741.rc234702673@nixpkgs.nixlore.dev>
References: <50741@nixpkgs.nixlore.dev> <50741.rc234702673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50741#discussion_r234706308
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/unstable.nix b/pkgs/development/compilers/gerbil/unstable.nix
> @@ -1,13 +1,13 @@
> [...]
>  
>  callPackage ./build.nix {
> -  version = "unstable-2018-09-06";
> -  git-version = "0.14-DEV";
> +  version = "unstable-2018-11-19";
> +  git-version = "0.15-DEV";
>    GAMBIT = gambit-unstable;
>    SRC = fetchgit {

Let me try again that way...

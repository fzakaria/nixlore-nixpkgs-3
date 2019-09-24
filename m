From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manticore: 2018.09.29 -> 2019.09.20
Date: Tue, 24 Sep 2019 13:25:53 +0000
Message-ID: <69350.rc327612272@nixpkgs.nixlore.dev>
In-Reply-To: <69350.patch.400431a0de94@nixpkgs.nixlore.dev>
References: <69350@nixpkgs.nixlore.dev> <69350.patch.400431a0de94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69350#discussion_r327612272
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/manticore/default.nix b/pkgs/development/compilers/manticore/default.nix
> @@ -1,15 +1,15 @@
>  { stdenv, fetchFromGitHub, coreutils, autoreconfHook, smlnj }:
>  
>  let
> -  rev= "47273c463fc3c5d0a0ae655cf75a4700bdb020b4";
> +  rev= "4528ccacdfd53d36f5959c005b27cd7ab6175b83";

Shall we just put this in with the rest of `fetchFromGitHub` while we’re here? Not sure what it’s doing up here.

From: "robbinch" <robbinch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: 20160511 -> 20160924
Date: Sat, 24 Sep 2016 10:06:56 +0000
Message-ID: <18913.rc80358004@nixpkgs.nixlore.dev>
In-Reply-To: <18913.rc80353591@nixpkgs.nixlore.dev>
References: <18913@nixpkgs.nixlore.dev> <18913.rc80353591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18913#discussion_r80358004
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/tinc/default.nix b/pkgs/development/tools/haskell/tinc/default.nix
> @@ -7,12 +7,12 @@
>  }:
>  mkDerivation {
>    pname = "tinc";
> -  version = "20160511";
> +  version = "20160924";
>    src = fetchFromGitHub {
> -    owner = "sol";
> +    owner = "robbinch";

Having said this, I can create a branch just for this on @sol's tinc repository just for this, as long as he doesn't mind.

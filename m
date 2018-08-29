From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vulkan: 1.1.77.0 -> 1.1.82.1
Date: Wed, 29 Aug 2018 00:14:38 +0000
Message-ID: <45195.rc213511255@nixpkgs.nixlore.dev>
In-Reply-To: <45195.rc212602802@nixpkgs.nixlore.dev>
References: <45195@nixpkgs.nixlore.dev> <45195.rc212602802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45195#discussion_r213511255
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/glslang/default.nix b/pkgs/development/compilers/glslang/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    name = "glslang-git-${version}";
> -  version = "2018-06-21";
> +  version = "2018-08-16";
>  
>    src = fetchFromGitHub {
> -    owner = "KhronosGroup";
> +    owner = "lenny-lunarg";

Looks that way. Are you thinking incorporating the patch nix-side would be better?

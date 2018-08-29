From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vulkan: 1.1.77.0 -> 1.1.82.1
Date: Wed, 29 Aug 2018 00:13:43 +0000
Message-ID: <45195.rc213511127@nixpkgs.nixlore.dev>
In-Reply-To: <45195.rc213492102@nixpkgs.nixlore.dev>
References: <45195@nixpkgs.nixlore.dev> <45195.rc213492102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45195#discussion_r213511127
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-headers/default.nix b/pkgs/development/libraries/vulkan-headers/default.nix
> @@ -1,15 +1,15 @@
>  { stdenv, fetchFromGitHub, cmake }:
>  stdenv.mkDerivation rec {
>    name = "vulkan-headers-${version}";
> -  version = "1.1.77.0";
> +  version = "1.1.82.1";

I could restrict the version change to -validation-layers; would that be preferable?

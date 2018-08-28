From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vulkan: 1.1.77.0 -> 1.1.82.1
Date: Tue, 28 Aug 2018 22:24:52 +0000
Message-ID: <45195.rc213492102@nixpkgs.nixlore.dev>
In-Reply-To: <45195.patch.328cb60be553@nixpkgs.nixlore.dev>
References: <45195@nixpkgs.nixlore.dev> <45195.patch.328cb60be553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45195#discussion_r213492102
X-GitHub-Login: Mic92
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

Does it have to be `version = "1.1.82.1";` instead of `version = "1.1.82.0";`?

From: "s1lvester" <s1lvester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rename keepassx2-http to keepassx-reboot
Date: Tue, 18 Oct 2016 07:14:57 +0000
Message-ID: <19638.rc83793753@nixpkgs.nixlore.dev>
In-Reply-To: <19638.patch.0bc186510af1@nixpkgs.nixlore.dev>
References: <19638@nixpkgs.nixlore.dev> <19638.patch.0bc186510af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19638#discussion_r83793753
X-GitHub-Login: s1lvester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/reboot.nix b/pkgs/applications/misc/keepassx/reboot.nix
> @@ -1,23 +1,23 @@
>  { stdenv, fetchFromGitHub, cmake, libgcrypt, qt5, zlib, libmicrohttpd, libXtst }:
>  
>  stdenv.mkDerivation rec {
> -  name = "keepassx2-http-unstable-${version}";
> -  version = "2016-05-27";
> +  name = "keepassx-reboot-${version}";
> +  version = "2.0.3-http";

Hi. Last time it was pointed out to me, that we shouldn't use these namespaces (I assume you're coming from arch too :wink: ) See. https://github.com/NixOS/nixpkgs/pull/17778#discussion-diff-75496293 by @RamKromberg 

I suggest we omit the ´-http´ since the packagename is different.

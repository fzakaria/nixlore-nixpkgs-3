From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rename keepassx2-http to keepassx-reboot
Date: Tue, 18 Oct 2016 15:21:31 +0000
Message-ID: <19638.rc83879523@nixpkgs.nixlore.dev>
In-Reply-To: <19638.rc83793753@nixpkgs.nixlore.dev>
References: <19638@nixpkgs.nixlore.dev> <19638.rc83793753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19638#discussion_r83879523
X-GitHub-Login: jonafato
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

`2.0.3-http` is the name of the tag being fetched from GitHub. If the version name is going to be a problem, I can decouple the version from the tag name. If it's not an issue, it's probably good to remain consistent with the source repository.

Let me know how I should proceed here.

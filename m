From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.hubUnstable: init at 2.3.0-pre10
Date: Sat, 17 Feb 2018 10:22:07 +0000
Message-ID: <35044.rc168918296@nixpkgs.nixlore.dev>
In-Reply-To: <35044@nixpkgs.nixlore.dev>
References: <35044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35044#discussion_r168918296
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/hub/default.nix b/pkgs/applications/version-management/git-and-tools/hub/default.nix
> @@ -1,40 +1,28 @@
> -{ stdenv, fetchgit, go, Security }:
> +{ stdenv, fetchgit, go, ronn, groff, utillinux, Security }:
>  
>  stdenv.mkDerivation rec {
>    name = "hub-${version}";
> -  version = "2.2.9";
> +  version = "2.3.0-pre10";

Usually we stick to stable versions unless there is a good reason (important bug fixes, fixes the build).

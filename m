From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.hubUnstable: init at 2.3.0-pre10
Date: Tue, 10 Apr 2018 14:53:10 +0000
Message-ID: <35044.rc180451508@nixpkgs.nixlore.dev>
In-Reply-To: <35044.rc168918296@nixpkgs.nixlore.dev>
References: <35044@nixpkgs.nixlore.dev> <35044.rc168918296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35044#discussion_r180451508
X-GitHub-Login: layus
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

Ok, let's go for hubUnstable.

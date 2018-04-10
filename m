From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.hubUnstable: init at 2.3.0-pre10
Date: Tue, 10 Apr 2018 14:11:59 +0000
Message-ID: <35044.rc180435710@nixpkgs.nixlore.dev>
In-Reply-To: <35044.rc168918296@nixpkgs.nixlore.dev>
References: <35044@nixpkgs.nixlore.dev> <35044.rc168918296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35044#discussion_r180435710
X-GitHub-Login: nlewo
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

I was also thinking to submit a PR to get this version (for the `ls` command). 
I think adding the `hubUnstable` attribute is a good tradeoff.

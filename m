From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1 -> git
Date: Fri, 14 Apr 2017 10:07:20 +0000
Message-ID: <24829.rc111556991@nixpkgs.nixlore.dev>
In-Reply-To: <24829.rc111387962@nixpkgs.nixlore.dev>
References: <24829@nixpkgs.nixlore.dev> <24829.rc111387962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24829#discussion_r111556991
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/apitrace/default.nix b/pkgs/applications/graphics/apitrace/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    name = "apitrace-${version}";
> -  version = "7.1";
> +  version = "7.1-git-20170411";

This was taken from our package naming convention as it would refer to an unreleased package after the 7.1 release: https://nixos.org/nixpkgs/manual/#sec-package-naming adding 7.1 or 7.1-pre would indicate the release 7.1 or a prelease of it, which this commit is not. We would take the convention suggested by @edolstra, if a  7.1 release would follow afterwards.

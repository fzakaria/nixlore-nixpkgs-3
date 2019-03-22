From: "pedropombeiro" <pedropombeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: add some fixes
Date: Fri, 22 Mar 2019 20:37:14 +0000
Message-ID: <57591.rc268331127@nixpkgs.nixlore.dev>
In-Reply-To: <57591.rc268315720@nixpkgs.nixlore.dev>
References: <57591@nixpkgs.nixlore.dev> <57591.rc268315720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57591#discussion_r268331127
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimagekit/default.nix b/pkgs/tools/package-management/appimagekit/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub
>  , pkgconfig, cmake, autoconf, automake, libtool
> -, wget, xxd, desktop-file-utils
> +, wget, xxd, desktop-file-utils, file

Good catch.

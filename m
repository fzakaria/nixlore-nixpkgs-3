From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: add some fixes
Date: Fri, 22 Mar 2019 19:46:24 +0000
Message-ID: <57591.rc268315720@nixpkgs.nixlore.dev>
In-Reply-To: <57591.patch.cad4b8574ef2@nixpkgs.nixlore.dev>
References: <57591@nixpkgs.nixlore.dev> <57591.patch.cad4b8574ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57591#discussion_r268315720
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimagekit/default.nix b/pkgs/tools/package-management/appimagekit/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub
>  , pkgconfig, cmake, autoconf, automake, libtool
> -, wget, xxd, desktop-file-utils
> +, wget, xxd, desktop-file-utils, file

You receive `file` argument, but you never use it. This has no effect on anything.

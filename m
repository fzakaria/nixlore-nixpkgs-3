From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgsh-unstable: Init at 2017-02-05
Date: Sat, 11 Feb 2017 15:27:14 +0000
Message-ID: <22657.rc100669564@nixpkgs.nixlore.dev>
In-Reply-To: <22657.rc100663904@nixpkgs.nixlore.dev>
References: <22657@nixpkgs.nixlore.dev> <22657.rc100663904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22657#discussion_r100669564
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/dgsh/default.nix b/pkgs/shells/dgsh/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchgit, autoconf, automake, pkgconfig,
> +  libtool, check, bison, git, gperf,
> +  perl, rsync, texinfo, help2man, gettext
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "dgsh-${version}";
> +  version = "nightly-2017-02-05";

Thanks, I have updated the name and version

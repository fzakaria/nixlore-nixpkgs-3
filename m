From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 19:28:19 +0000
Message-ID: <64319.rc300779610@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc300563863@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc300563863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300779610
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/cling.nix b/pkgs/applications/science/misc/root/cling.nix
> @@ -0,0 +1,64 @@
> +{ stdenv, python, wget, fetchFromGitHub, libffi, cacert, git, cmake, llvm, ncurses, zlib, fetchgit, glibc, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "cling";

My understanding that 2019-07-05 doesn't describe the version accurately. You build cling from `rev = "5789f5b2eb14ff8e14e6297fe3a449d0ef794f17"` which comes from 2018-11-20, there were many more commits in master branch since then.

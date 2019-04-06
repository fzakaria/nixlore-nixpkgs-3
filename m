From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyre: 0.0.20 -> 0.0.22
Date: Sat, 06 Apr 2019 14:14:22 +0000
Message-ID: <58618.rc272797042@nixpkgs.nixlore.dev>
In-Reply-To: <58618.patch.e6ebd0553c6c@nixpkgs.nixlore.dev>
References: <58618@nixpkgs.nixlore.dev> <58618.patch.e6ebd0553c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58618#discussion_r272797042
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyre/default.nix b/pkgs/development/tools/pyre/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, fetchFromGitHub, ocamlPackages, writeScript
> -, dune, python3, rsync, buck, watchman }:
> +, dune, python3, rsync, buck, watchman, sqlite }:
>  let
>    # Manually set version - the setup script requires
>    # hg and git + keeping the .git directory around.
> -  pyre-version = "0.0.20";  # also change typeshed revision below with $pyre-src/.typeshed-version
> +  pyre-version = "0.0.21";  # also change typeshed revision below with $pyre-src/.typeshed-version

Version 0.0.22 is out.

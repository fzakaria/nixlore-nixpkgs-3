From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h5utils: init at 1.13.1
Date: Sat, 17 Mar 2018 19:01:26 +0000
Message-ID: <37092.rc175266991@nixpkgs.nixlore.dev>
In-Reply-To: <37092.patch.8ade9e670570@nixpkgs.nixlore.dev>
References: <37092@nixpkgs.nixlore.dev> <37092.patch.8ade9e670570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37092#discussion_r175266991
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/h5utils/default.nix b/pkgs/tools/misc/h5utils/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl, hdf5, lib }:
> +
> +let
> +  mpi = hdf5.mpi;

(non blocking) This was not helping me to read your code. So from my point of view, this could be removed.

From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.pass-git-helper: init at 0.4
Date: Sat, 22 Sep 2018 11:48:25 +0000
Message-ID: <47056.rc219669389@nixpkgs.nixlore.dev>
In-Reply-To: <47056.rc219622732@nixpkgs.nixlore.dev>
References: <47056@nixpkgs.nixlore.dev> <47056.rc219622732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47056#discussion_r219669389
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix b/pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, isPy3k, fetchFromGitHub, pyxdg }:
> +
> +buildPythonPackage rec {
> +  pname   = "git-pass-helper";

Sure, you are right.

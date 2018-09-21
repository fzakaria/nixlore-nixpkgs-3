From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.pass-git-helper: init at 0.4
Date: Fri, 21 Sep 2018 15:31:12 +0000
Message-ID: <47056.rc219538045@nixpkgs.nixlore.dev>
In-Reply-To: <47056@nixpkgs.nixlore.dev>
References: <47056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47056#discussion_r219538045
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pass-git-helper/default.nix b/pkgs/development/tools/pass-git-helper/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, isPy3k, fetchFromGitHub, pyxdg }:
> +
> +buildPythonPackage rec {
> +  pname   = "git-pass-helper";

We put most git related packages into `pkgs/applications/version-management/git-and-tools`. Would this one fit there too?

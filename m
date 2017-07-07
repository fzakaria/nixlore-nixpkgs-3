From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-big-picture: init at 0.9.0
Date: Fri, 07 Jul 2017 13:46:50 +0000
Message-ID: <27206.rc126150202@nixpkgs.nixlore.dev>
In-Reply-To: <27206.patch.4ae629dd9191@nixpkgs.nixlore.dev>
References: <27206@nixpkgs.nixlore.dev> <27206.patch.4ae629dd9191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27206#discussion_r126150202
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
> @@ -0,0 +1,23 @@
> +{ fetchgit, python2Packages, stdenv, git, graphviz }:
> +
> +python2Packages.buildPythonApplication rec {
> +    pname = "git-big-picture";

please check the indentation

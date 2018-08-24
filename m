From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 10.8.0 -> 11.3.0, gitlab-ee: init at 11.3.0
Date: Fri, 24 Aug 2018 11:13:54 +0000
Message-ID: <45574.rc212596067@nixpkgs.nixlore.dev>
In-Reply-To: <45574.patch.c6f6eb54c235@nixpkgs.nixlore.dev>
References: <45574@nixpkgs.nixlore.dev> <45574.patch.c6f6eb54c235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45574#discussion_r212596067
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab-shell/default.nix b/pkgs/applications/version-management/gitlab-shell/default.nix
> @@ -1,20 +1,17 @@
> [...]
> +{ stdenv, ruby, bundler, fetchgit, go }:
>  
>  stdenv.mkDerivation rec {
> -  version = "7.1.2";
> +  version = "8.1.1";
>    name = "gitlab-shell-${version}";
>  
> -  srcs = fetchFromGitLab {

Why did you change this?

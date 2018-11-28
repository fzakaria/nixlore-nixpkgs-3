From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-reparent: init at 2018-11-27
Date: Wed, 28 Nov 2018 02:25:29 +0000
Message-ID: <51157.rc236921099@nixpkgs.nixlore.dev>
In-Reply-To: <51157.patch.1fc0eee80c93@nixpkgs.nixlore.dev>
References: <51157@nixpkgs.nixlore.dev> <51157.patch.1fc0eee80c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51157#discussion_r236921099
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-reparent/default.nix b/pkgs/applications/version-management/git-and-tools/git-reparent/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, makeWrapper, git, gnused }:
> +
> +stdenv.mkDerivation rec {
> +  name = "git-reparent-${version}";
> +  version = "2018-11-27";

The commit itself is from 2017-09-03, so it would maybe be a better date to set as a version?

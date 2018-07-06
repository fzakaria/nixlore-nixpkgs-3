From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Fri, 06 Jul 2018 14:25:24 +0000
Message-ID: <43018.rc200669632@nixpkgs.nixlore.dev>
In-Reply-To: <43018.rc200663293@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev> <43018.rc200663293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#discussion_r200669632
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel-deps/default.nix b/pkgs/development/tools/build-managers/bazel/bazel-deps/default.nix
> @@ -0,0 +1,57 @@
> +{ stdenv, buildBazelPackage, lib, fetchFromGitHub, git, jre, makeWrapper }:
> +
> +buildBazelPackage rec {
> +  name = "bazel-deps";
> +  version = "2018-05-31";

Thanks for the correction!

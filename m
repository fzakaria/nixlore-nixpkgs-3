From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-buildtools: 0.22.0 -> unstable-2019-06-21
Date: Wed, 10 Jul 2019 02:19:53 +0000
Message-ID: <64537.rc301862625@nixpkgs.nixlore.dev>
In-Reply-To: <64537.patch.fc08fd40a537@nixpkgs.nixlore.dev>
References: <64537@nixpkgs.nixlore.dev> <64537.patch.fc08fd40a537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64537#discussion_r301862625
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/buildtools/default.nix b/pkgs/development/tools/build-managers/bazel/buildtools/default.nix
> @@ -1,16 +1,16 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:

`fetchhg, fetchbzr, fetchsvn` don't seem to be used, were they added by `go2nix`?

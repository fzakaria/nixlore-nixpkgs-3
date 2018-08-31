From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hangups 0.4.5
Date: Fri, 31 Aug 2018 13:05:24 +0000
Message-ID: <44425.rc214346594@nixpkgs.nixlore.dev>
In-Reply-To: <44425.patch.8c41349aaa41@nixpkgs.nixlore.dev>
References: <44425@nixpkgs.nixlore.dev> <44425.patch.8c41349aaa41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44425#discussion_r214346594
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readlike/default.nix b/pkgs/development/python-modules/readlike/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildPythonPackage, fetchPypi, lib }:

Either `stdenv` or `lib`.

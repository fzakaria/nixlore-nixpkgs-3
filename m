From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hangups 0.4.5
Date: Fri, 31 Aug 2018 13:05:18 +0000
Message-ID: <44425.rc214346575@nixpkgs.nixlore.dev>
In-Reply-To: <44425.patch.8c41349aaa41@nixpkgs.nixlore.dev>
References: <44425@nixpkgs.nixlore.dev> <44425.patch.8c41349aaa41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44425#discussion_r214346575
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ReParser/default.nix b/pkgs/development/python-modules/ReParser/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildPythonPackage, fetchPypi, isPy3k, lib}:

Either `stdenv` or `lib`.

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: 4.17.1 -> 5.0.0
Date: Sun, 15 Sep 2019 13:55:09 +0000
Message-ID: <68276.rc324464098@nixpkgs.nixlore.dev>
In-Reply-To: <68276.patch.9f508e8ebaf2@nixpkgs.nixlore.dev>
References: <68276@nixpkgs.nixlore.dev> <68276.patch.9f508e8ebaf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68276#discussion_r324464098
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-utilities/default.nix b/pkgs/development/libraries/cpp-utilities/default.nix
> @@ -1,14 +1,14 @@
> -{ stdenv, fetchFromGitHub, cmake, cppunit }:
> +{ gcc9Stdenv, fetchFromGitHub, cmake, cppunit }:

Is gcc9Stdenv really needed? (I think the custom stdenvs are mostly for use outside of nixpkgs, to keep things simpler inside nixpkgs.)

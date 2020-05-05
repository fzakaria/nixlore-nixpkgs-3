From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 05 May 2020 20:59:43 +0000
Message-ID: <76653.rc420402939@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420402939
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/iowa-stdlib/default.nix b/pkgs/development/libraries/agda/iowa-stdlib/default.nix
> @@ -1,8 +1,8 @@
> -{ stdenv, agda, fetchFromGitHub }:
> +{ stdenv, mkDerivation, Agda, fetchFromGitHub }:

`Agda` argument is unused.

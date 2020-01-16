From: "HugoReeves" <HugoReeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topgrade: fix, add darwin Foundation framework
Date: Thu, 16 Jan 2020 00:54:10 +0000
Message-ID: <77700.rc367183055@nixpkgs.nixlore.dev>
In-Reply-To: <77700.rc367180895@nixpkgs.nixlore.dev>
References: <77700@nixpkgs.nixlore.dev> <77700.rc367180895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77700#discussion_r367183055
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/topgrade/default.nix b/pkgs/tools/misc/topgrade/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, rustPlatform }:
> +{ stdenv, fetchFromGitHub, rustPlatform, darwin }:

Should be resolved now. Thanks for the detailed correction and your work as a reviewer :thumbsup:

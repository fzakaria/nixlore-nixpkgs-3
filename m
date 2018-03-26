From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cquery: init at 2018-03-25
Date: Mon, 26 Mar 2018 21:50:24 +0000
Message-ID: <37890.rc177246099@nixpkgs.nixlore.dev>
In-Reply-To: <37890.patch.04f3b76dcec2@nixpkgs.nixlore.dev>
References: <37890@nixpkgs.nixlore.dev> <37890.patch.04f3b76dcec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37890#discussion_r177246099
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cquery/default.nix b/pkgs/development/tools/misc/cquery/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, fetchFromGitHub, makeWrapper
> +, cmake, llvmPackages, ncurses }:
> +
> +let
> +  src = fetchFromGitHub {
> +    owner = "cquery-project";
> +    repo = "cquery";
> +    rev = "e45a9ebbb6d8bfaf8bf1a3135b6faa910afea37e";

How about a released version? https://github.com/cquery-project/cquery/releases

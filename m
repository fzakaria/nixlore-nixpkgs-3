From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcint: init at 3.0.19
Date: Mon, 03 Feb 2020 22:59:36 +0000
Message-ID: <78871.rc374390126@nixpkgs.nixlore.dev>
In-Reply-To: <78871.rc374314087@nixpkgs.nixlore.dev>
References: <78871@nixpkgs.nixlore.dev> <78871.rc374314087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78871#discussion_r374390126
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcint/default.nix b/pkgs/development/libraries/libcint/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, cmake
> +, openblas
> +, python

I was just about to ask you to note that in a comment, but I see you already did. Great :)

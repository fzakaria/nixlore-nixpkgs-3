From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcint: init at 3.0.19
Date: Mon, 03 Feb 2020 20:07:42 +0000
Message-ID: <78871.rc374314087@nixpkgs.nixlore.dev>
In-Reply-To: <78871.patch.3e5789a223c0@nixpkgs.nixlore.dev>
References: <78871@nixpkgs.nixlore.dev> <78871.patch.3e5789a223c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78871#discussion_r374314087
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

Should this maybe be `python3` instead? `python` still points to `python2`.

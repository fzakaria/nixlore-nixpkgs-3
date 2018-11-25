From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sun, 25 Nov 2018 09:43:25 +0000
Message-ID: <50951.rc236066493@nixpkgs.nixlore.dev>
In-Reply-To: <50951.rc236065398@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.rc236065398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236066493
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gentools/default.nix b/pkgs/development/python-modules/gentools/default.nix
> @@ -0,0 +1,31 @@
> +{ buildPythonPackage, lib, fetchFromGitHub, pytest
> +, typing, funcsigs
> +, isPy27, isPy33, isPy34

Ops, shouldn't commit early in the morning ^_^

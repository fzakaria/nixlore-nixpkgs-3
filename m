From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 10:52:23 +0000
Message-ID: <45890.rc214510587@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r214510587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10422,6 +10433,7 @@ in {
>    pygpgme = callPackage ../development/python-modules/pygpgme { };
>  
>    pylint = callPackage ../development/python-modules/pylint { };
> +  pylint1 = callPackage ../development/python-modules/pylint/1.9.nix { };

Do it here as suggested for astroid.

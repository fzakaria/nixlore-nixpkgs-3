From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: introduce NIX_PYTHONPREFIX in order to set site.PREFIXES
Date: Sat, 14 Mar 2020 16:59:23 +0000
Message-ID: <82453.rc392602818@nixpkgs.nixlore.dev>
In-Reply-To: <82453.rc392601428@nixpkgs.nixlore.dev>
References: <82453@nixpkgs.nixlore.dev> <82453.rc392601428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82453#discussion_r392602818
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests/test_nix_pythonprefix/default.nix b/pkgs/development/interpreters/python/tests/test_nix_pythonprefix/default.nix
> @@ -0,0 +1,25 @@
> +{ interpreter, pkgs }:

Agreed, also switched to using `callPackage`.

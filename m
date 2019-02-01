From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] papis: 0.6 -> 0.7.5
Date: Fri, 01 Feb 2019 12:09:29 +0000
Message-ID: <55009.rc253028661@nixpkgs.nixlore.dev>
In-Reply-To: <55009.rc252897169@nixpkgs.nixlore.dev>
References: <55009@nixpkgs.nixlore.dev> <55009.rc252897169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55009#discussion_r253028661
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/papis/default.nix b/pkgs/tools/misc/papis/default.nix
> @@ -1,52 +1,48 @@
> -{ lib, fetchFromGitHub, bashInteractive
> -, python3, vim
> +{ lib, fetchFromGitHub, fetchpatch
> +, python36, xdg_utils

That's discouraged because it doesn't allow the overriding of Python packages for specific applications.

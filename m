From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.magic-wormhole: 0.10.4 -> 0.10.5
Date: Mon, 19 Feb 2018 13:44:43 +0000
Message-ID: <35175.rc169079081@nixpkgs.nixlore.dev>
In-Reply-To: <35175.rc169069293@nixpkgs.nixlore.dev>
References: <35175@nixpkgs.nixlore.dev> <35175.rc169069293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35175#discussion_r169079081
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
> @@ -3,7 +3,6 @@
>  , fetchPypi
>  , pythonAtLeast
>  , nettools
> -, glibcLocales

Tests work without it, so why should it be included?

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.magic-wormhole: 0.10.4 -> 0.10.5
Date: Mon, 19 Feb 2018 14:08:58 +0000
Message-ID: <35175.rc169085327@nixpkgs.nixlore.dev>
In-Reply-To: <35175.rc169069293@nixpkgs.nixlore.dev>
References: <35175@nixpkgs.nixlore.dev> <35175.rc169069293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35175#discussion_r169085327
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

No I didn't since I don't use magic-wormhole. I just came across the build failure.
However, I only ever saw `glibcLocales` added to make the tests run by setting something like `LC_ALL`.

From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.magic-wormhole: 0.10.4 -> 0.10.5
Date: Mon, 19 Feb 2018 13:04:03 +0000
Message-ID: <35175.rc169069293@nixpkgs.nixlore.dev>
In-Reply-To: <35175.patch.bc25df287a4c@nixpkgs.nixlore.dev>
References: <35175@nixpkgs.nixlore.dev> <35175.patch.bc25df287a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35175#discussion_r169069293
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
> @@ -3,7 +3,6 @@
>  , fetchPypi
>  , pythonAtLeast
>  , nettools
> -, glibcLocales

Could you edit the second commit message and explain why you removed this?

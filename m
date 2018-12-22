From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cli-helpers: fix missing dependencies
Date: Sat, 22 Dec 2018 19:40:27 +0000
Message-ID: <52692.rc243744679@nixpkgs.nixlore.dev>
In-Reply-To: <52692.patch.7bb0ceb94617@nixpkgs.nixlore.dev>
References: <52692@nixpkgs.nixlore.dev> <52692.patch.7bb0ceb94617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52692#discussion_r243744679
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cli-helpers/default.nix b/pkgs/development/python-modules/cli-helpers/default.nix
> @@ -1,11 +1,13 @@
>  { lib
>  , buildPythonPackage
>  , fetchPypi
> +, configobj
>  , terminaltables
>  , tabulate
>  , backports_csv
>  , wcwidth

Remove it here as well.

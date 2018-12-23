From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cli-helpers: fix missing dependencies
Date: Sun, 23 Dec 2018 10:01:57 +0000
Message-ID: <52692.rc243758243@nixpkgs.nixlore.dev>
In-Reply-To: <52692.rc243744679@nixpkgs.nixlore.dev>
References: <52692@nixpkgs.nixlore.dev> <52692.rc243744679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52692#discussion_r243758243
X-GitHub-Login: jokogr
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

Again, this is much needed.

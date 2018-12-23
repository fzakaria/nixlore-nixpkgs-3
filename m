From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cli-helpers: fix missing dependencies
Date: Sun, 23 Dec 2018 16:07:47 +0000
Message-ID: <52692.rc243768739@nixpkgs.nixlore.dev>
In-Reply-To: <52692.rc243744668@nixpkgs.nixlore.dev>
References: <52692@nixpkgs.nixlore.dev> <52692.rc243744668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52692#discussion_r243768739
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cli-helpers/default.nix b/pkgs/development/python-modules/cli-helpers/default.nix
> @@ -19,12 +21,13 @@ buildPythonPackage rec {
>    };
>  
>    propagatedBuildInputs = [
> +    configobj
>      terminaltables
>      tabulate
>      wcwidth

I see, then it's good.

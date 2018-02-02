From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: fix build
Date: Fri, 02 Feb 2018 19:04:16 +0000
Message-ID: <34537.rc165731265@nixpkgs.nixlore.dev>
In-Reply-To: <34537.rc165727123@nixpkgs.nixlore.dev>
References: <34537@nixpkgs.nixlore.dev> <34537.rc165727123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34537#discussion_r165731265
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -1,8 +1,8 @@
> [...]
>  , capstone, paramiko, pip, psutil
> -, pyelftools, pypandoc, pyserial, dateutil
> -, requests, tox, pandoc, unicorn, intervaltree }:
> +, pyelftools, pyserial, dateutil
> +, requests, tox, unicorn, intervaltree }:
>  
>  buildPythonPackage rec {
>    version = "3.11.0";

Ok, I thought it was mandatory, apparently not :P

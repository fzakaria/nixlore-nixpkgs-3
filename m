From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: update documentation
Date: Wed, 10 Oct 2018 00:49:27 +0000
Message-ID: <48132.rc223908011@nixpkgs.nixlore.dev>
In-Reply-To: <48132.patch.24be67f474f1@nixpkgs.nixlore.dev>
References: <48132@nixpkgs.nixlore.dev> <48132.patch.24be67f474f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48132#discussion_r223908011
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -186,7 +186,7 @@ building Python libraries is `buildPythonPackage`. Let's see how we can build th
>  `toolz` package.
>  
>  ```nix
> -{ # ...
> +{ lib, buildPythonPackage, fetchPypi }:

I think it's useful to have these to note that you don't just pass `python` to python modules.

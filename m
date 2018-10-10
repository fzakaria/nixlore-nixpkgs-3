From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: update documentation
Date: Wed, 10 Oct 2018 00:47:35 +0000
Message-ID: <48132.rc223907725@nixpkgs.nixlore.dev>
In-Reply-To: <48132.patch.24be67f474f1@nixpkgs.nixlore.dev>
References: <48132@nixpkgs.nixlore.dev> <48132.patch.24be67f474f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48132#discussion_r223907725
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -655,6 +654,9 @@ Another difference is that `buildPythonPackage` by default prefixes the names of
>  the packages with the version of the interpreter. Because this is irrelevant for
>  applications, the prefix is omitted.
>  
> +When packaging a python application with `buildPythonApplication`, it should be
> +invoked with `callPackage` and passed `python` or `pythonPackages`.

One of the issues with the python packages is that there are a handful of historical bad examples floating around.  In this PR I'm making an effort to start noting some of the best practices, though there's more editing to be done for sure.

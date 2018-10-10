From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qiskit: 0.5.7 -> 0.6.1
Date: Wed, 10 Oct 2018 21:13:24 +0000
Message-ID: <48152.rc224243687@nixpkgs.nixlore.dev>
In-Reply-To: <48152.patch.c7ac364278a5@nixpkgs.nixlore.dev>
References: <48152@nixpkgs.nixlore.dev> <48152.patch.c7ac364278a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48152#discussion_r224243687
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
> @@ -2,6 +2,8 @@
>  , isPy3k
>  , buildPythonPackage
>  , fetchPypi
> +, fetchurl
> +, python

`fetchurl` and `python` are not used anywhere. Why add them?

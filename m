From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.objexplore: 1.6.2 -> 1.7.0
Date: Thu, 24 Dec 2026 22:46:26 +0000
Message-ID: <607064.rc5050751000@nixpkgs.nixlore.dev>
In-Reply-To: <607064.patch.fe6a7c7f6018@nixpkgs.nixlore.dev>
References: <607064@nixpkgs.nixlore.dev> <607064.patch.fe6a7c7f6018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607064#discussion_r5050751000
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/objexplore/default.nix b/pkgs/development/python-modules/objexplore/default.nix
> @@ -2,33 +2,31 @@
> [...]
>    blessed,
>    rich,
>    pytestCheckHook,
>    pandas,
>  }:
>  
> -buildPythonPackage {
> +buildPythonPackage rec {

Let's use FA :)

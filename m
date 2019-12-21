From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: 4.41.0 -> 4.51.1
Date: Sat, 21 Dec 2019 18:54:49 +0000
Message-ID: <76111.rc360662914@nixpkgs.nixlore.dev>
In-Reply-To: <76111.patch.f886347d86ef@nixpkgs.nixlore.dev>
References: <76111@nixpkgs.nixlore.dev> <76111.patch.f886347d86ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76111#discussion_r360662914
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
> @@ -9,7 +9,7 @@ buildPythonPackage rec {
>    # pytz fake_factory django numpy pytest
>    # If you need these, you can just add them to your environment.
>  
> -  version = "4.41.0";
> +  version = "4.51.1";

You forgot to update `sha256`.

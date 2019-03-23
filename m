From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.joblib: 0.12.4 -> 0.13.2
Date: Sat, 23 Mar 2019 04:33:07 +0000
Message-ID: <57906.rc268381904@nixpkgs.nixlore.dev>
In-Reply-To: <57906.patch.44664c3a1ac9@nixpkgs.nixlore.dev>
References: <57906@nixpkgs.nixlore.dev> <57906.patch.44664c3a1ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57906#discussion_r268381904
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , buildPythonPackage
> -, fetchFromGitHub
> +, fetchPypi
> +, fetchpatch

This is not used

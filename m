From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix 8 python packages in python-unstable
Date: Wed, 17 Jul 2019 13:26:17 +0000
Message-ID: <64952.rc304399028@nixpkgs.nixlore.dev>
In-Reply-To: <64952.rc304187800@nixpkgs.nixlore.dev>
References: <64952@nixpkgs.nixlore.dev> <64952.rc304187800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64952#discussion_r304399028
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-annotate/default.nix b/pkgs/development/python-modules/pytest-annotate/default.nix
> @@ -14,9 +14,17 @@ buildPythonPackage rec {
>      sha256 = "03e4dece2d1aa91666034f1b2e8bb7a7b8c6be11baf3cf2929b26eea5c6e86f3";
>    };
>  
> -  propagatedBuildInputs = [ pyannotate pytest ];
> +  propagatedBuildInputs = [
> +    pyannotate
> +    pytest

Fixed.

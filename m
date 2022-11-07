From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Mon, 07 Nov 2022 23:21:06 +0000
Message-ID: <61253.rc1015992860@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.0a108d09d5b3@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.0a108d09d5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r1015992860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgaug/default.nix b/pkgs/development/python-modules/imgaug/default.nix
> @@ -43,11 +43,16 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> -  checkPhase = ''
> -     pytest ./test
> -  '';
> +  # checkPhase = ''
> +  #    pytest
> +  # '';

We want to run them

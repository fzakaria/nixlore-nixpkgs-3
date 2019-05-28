From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.poetry: 0.12.10 -> 0.12.12
Date: Tue, 28 May 2019 07:04:22 +0000
Message-ID: <59506.rc287955221@nixpkgs.nixlore.dev>
In-Reply-To: <59506.patch.0ad9fc7706fe@nixpkgs.nixlore.dev>
References: <59506@nixpkgs.nixlore.dev> <59506.patch.0ad9fc7706fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59506#discussion_r287955221
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -45,6 +46,8 @@ in buildPythonPackage rec {
>        "requests-toolbelt>=0.8.0,<0.10.0"
>    '';
> 
> +  format = "pyproject";

:tada:

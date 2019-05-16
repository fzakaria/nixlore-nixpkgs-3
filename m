From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.pyqt5: 5.11.3 -> 5.12
Date: Thu, 16 May 2019 17:47:33 +0000
Message-ID: <56354.rc284824459@nixpkgs.nixlore.dev>
In-Reply-To: <56354.patch.ad3525a28a89@nixpkgs.nixlore.dev>
References: <56354@nixpkgs.nixlore.dev> <56354.patch.ad3525a28a89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56354#discussion_r284824459
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -12,13 +12,13 @@ let
>    sip = pythonPackages.sip.override { sip-module = "PyQt5.sip"; };
>  
>  in buildPythonPackage rec {
> -  pname = "PyQt";
> -  version = "5.11.3";
> +  pname = "pyqt";
> +  version = "5.12";

```suggestion
  version = "5.12.1";
```

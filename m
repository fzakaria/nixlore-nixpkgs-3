From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.xdg: init at 4.0.1
Date: Thu, 26 Mar 2020 17:45:22 +0000
Message-ID: <83389.rc398769224@nixpkgs.nixlore.dev>
In-Reply-To: <83389.rc398523977@nixpkgs.nixlore.dev>
References: <83389@nixpkgs.nixlore.dev> <83389.rc398523977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83389#discussion_r398769224
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -36,7 +36,7 @@ in buildPythonPackage rec {
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0y528095njf28isbcp5iwbf12j67xhxnrkac93pws0zy133v7kc1";
> +    sha256 = "02h387k0xssvv78yy82pcpknpq4w5ym2in1zl8cg9r5wljl5w6cf";

I checked indeed. Sad it's not immutable :( I hope it's a LGTM update on their side, it doesn't seem possible to check the different uploads from https://pypi.org/project/poetry/1.0.5/

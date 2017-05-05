From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ltc_scrypt: init at 1.0
Date: Fri, 05 May 2017 19:28:22 +0000
Message-ID: <25542.rc115071444@nixpkgs.nixlore.dev>
In-Reply-To: <25542.rc115069083@nixpkgs.nixlore.dev>
References: <25542@nixpkgs.nixlore.dev> <25542.rc115069083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25542#discussion_r115071444
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13940,6 +13940,23 @@ in {
>      };
>    });
>  
> +  ltc_scrypt = buildPythonPackage rec {

Or is it because

> Expressions for Python libraries are supposed to be in `pkgs/development/python-modules/<name>/default.nix`.

If that's the standard, I see almost no other library in this file following it.

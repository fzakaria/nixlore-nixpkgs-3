From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ltc_scrypt: init at 1.0
Date: Fri, 05 May 2017 19:25:53 +0000
Message-ID: <25542.rc115071060@nixpkgs.nixlore.dev>
In-Reply-To: <25542.rc115069083@nixpkgs.nixlore.dev>
References: <25542@nixpkgs.nixlore.dev> <25542.rc115069083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25542#discussion_r115071060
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

Should it be moved because of the following?

> Python packages that do not need to be available for each interpreter version do not belong in this packages set.

If so, where should it be moved to?

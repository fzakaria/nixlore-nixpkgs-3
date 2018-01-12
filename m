From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auquantoolbox: init at 2.0.8
Date: Fri, 12 Jan 2018 16:23:52 +0000
Message-ID: <33782.rc161265233@nixpkgs.nixlore.dev>
In-Reply-To: <33782.patch.7baa07a15e1d@nixpkgs.nixlore.dev>
References: <33782@nixpkgs.nixlore.dev> <33782.patch.7baa07a15e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33782#discussion_r161265233
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11702,6 +11702,14 @@ in {
>      blas = pkgs.openblasCompat;
>    };
>  
> +  auquantoolbox = callPackage ../development/python-modules/auquantoolbox { };

try not to make the ordering even worse

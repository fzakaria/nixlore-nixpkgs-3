From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hieroglyph: init at 0.7.1
Date: Sun, 05 Mar 2017 10:07:19 +0000
Message-ID: <23251.rc104308912@nixpkgs.nixlore.dev>
In-Reply-To: <23251.patch.78ede3ab1f3a@nixpkgs.nixlore.dev>
References: <23251@nixpkgs.nixlore.dev> <23251.patch.78ede3ab1f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23251#discussion_r104308912
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -24675,6 +24675,30 @@ in {
>      doCheck = false;
>    };
>  
> +  hieroglyph = buildPythonPackage (rec {

please move this expression to `pkgs/development/python-modules/hieroglyph/default.nix`

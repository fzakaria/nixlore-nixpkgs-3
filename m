From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.textacy: init at 0.4.1
Date: Thu, 14 Sep 2017 07:36:33 +0000
Message-ID: <29334.rc138817377@nixpkgs.nixlore.dev>
In-Reply-To: <29334.patch.fdb90edc6cc2@nixpkgs.nixlore.dev>
References: <29334@nixpkgs.nixlore.dev> <29334.patch.fdb90edc6cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29334#discussion_r138817377
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14313,6 +14313,20 @@ in {
>       };
>     };
>  
> +   cachetools = buildPythonPackage rec {

separate file in `python-modules/`

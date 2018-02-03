From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Sat, 03 Feb 2018 08:10:42 +0000
Message-ID: <34296.rc165808502@nixpkgs.nixlore.dev>
In-Reply-To: <34296.patch.b532cc3766ac@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.patch.b532cc3766ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r165808502
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5667,6 +5686,24 @@ in {
>      };
>    };
>  
> +  # needed for isso 0.10.6
> +  misaka_1 = buildPythonPackage rec {

This one will need to be added locally to the application `isso`, and not here in `python-packages.nix`.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watson: init at 1.4.0
Date: Thu, 04 May 2017 18:01:46 +0000
Message-ID: <25296.rc114847873@nixpkgs.nixlore.dev>
In-Reply-To: <25296.patch.401ace9cd32d@nixpkgs.nixlore.dev>
References: <25296@nixpkgs.nixlore.dev> <25296.patch.401ace9cd32d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25296#discussion_r114847873
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5184,6 +5184,24 @@ in {
>      };
>    };
>  
> +  pytest-datafiles = buildPythonPackage rec {

as mentioned in the header of the file as well as in the docs, this should be in a separate file

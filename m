From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.phpserialize: init at 1.3
Date: Fri, 05 May 2017 05:17:28 +0000
Message-ID: <25521.rc114933140@nixpkgs.nixlore.dev>
In-Reply-To: <25521.patch.2399ba77b7db@nixpkgs.nixlore.dev>
References: <25521@nixpkgs.nixlore.dev> <25521.patch.2399ba77b7db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25521#discussion_r114933140
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8833,6 +8833,27 @@ in {
>      };
>    };
>  
> +  phpserialize = buildPythonPackage rec {

check header of this file, this file needs to be moved

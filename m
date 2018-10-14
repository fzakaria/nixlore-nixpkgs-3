From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.atomman: init at 1.2.3
Date: Sun, 14 Oct 2018 13:56:21 +0000
Message-ID: <48183.rc224993693@nixpkgs.nixlore.dev>
In-Reply-To: <48183.rc224952910@nixpkgs.nixlore.dev>
References: <48183@nixpkgs.nixlore.dev> <48183.rc224952910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48183#discussion_r224993693
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -252,6 +254,8 @@ in {
>  
>    btchip = callPackage ../development/python-modules/btchip { };
>  
> +  DataModelDict = callPackage ../development/python-modules/DataModelDict { };

Fixed.

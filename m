From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BoltzTraP2: init at 18.9.1
Date: Sat, 13 Oct 2018 13:37:00 +0000
Message-ID: <48182.rc224960376@nixpkgs.nixlore.dev>
In-Reply-To: <48182.rc224952963@nixpkgs.nixlore.dev>
References: <48182@nixpkgs.nixlore.dev> <48182.rc224952963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48182#discussion_r224960376
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1137,6 +1137,8 @@ in {
>      enablePython = true;
>    });
>  
> +  BoltzTraP2 = callPackage ../development/python-modules/BoltzTraP2 { };

I spent some time reading the nixpkgs manual last night. The 18.09 manuals are significantly better than 18.03 (could be that I understand more of it now). I did see that attribute names should be normalized. Thanks!

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pantable: init at 0.12.2
Date: Fri, 15 Feb 2019 10:40:46 +0000
Message-ID: <55797.rc257184969@nixpkgs.nixlore.dev>
In-Reply-To: <55797.patch.7fe38c247e40@nixpkgs.nixlore.dev>
References: <55797@nixpkgs.nixlore.dev> <55797.patch.7fe38c247e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55797#discussion_r257184969
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3191,6 +3193,10 @@ in {
>  
>    neuronpy = callPackage ../development/python-modules/neuronpy { };
>  
> +  panflute = callPackage ../tools/text/panflute { };

please read the header of this file

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Upgrade to latest Scrapy with Python3 support. Upgrade/add dependencies:
Date: Sun, 18 Sep 2016 20:38:10 +0000
Message-ID: <18745.rc79314542@nixpkgs.nixlore.dev>
In-Reply-To: <18745.patch.22e38701a09a@nixpkgs.nixlore.dev>
References: <18745@nixpkgs.nixlore.dev> <18745.patch.22e38701a09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18745#discussion_r79314542
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17041,6 +17041,29 @@ in modules // {
>      };
>    };
>  
> +  parsel = pkgs.python35Packages.buildPythonPackage rec {

`pkgs.python35Packages.` should not be here

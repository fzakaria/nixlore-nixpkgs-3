From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Thu, 29 Mar 2018 03:39:43 +0000
Message-ID: <38022.rc177946660@nixpkgs.nixlore.dev>
In-Reply-To: <38022.rc177918292@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev> <38022.rc177918292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r177946660
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10065,6 +10065,27 @@ in {
>      };
>    };
>  
> +  OWSLib = buildPythonPackage rec {

Yes. There is a mix of inline and separate file in python-packages. Is the standard to move to separate file?

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Python language server provider
Date: Thu, 04 Jan 2018 03:16:05 +0000
Message-ID: <31180.rc159574953@nixpkgs.nixlore.dev>
In-Reply-To: <31180.rc159380992@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev> <31180.rc159380992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180#discussion_r159574953
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16457,6 +16457,11 @@ with pkgs;
>  
>    pythonmagick = callPackage ../applications/graphics/PythonMagick { };
>  
> +  python-language-server = callPackage ../servers/python-language-server {

thanks for the tip, it has bothered me for a while to list packages manually.

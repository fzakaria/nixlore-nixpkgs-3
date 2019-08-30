From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.opentracing: init at 2.2.0
Date: Fri, 30 Aug 2019 12:46:17 +0000
Message-ID: <67760.rc319495421@nixpkgs.nixlore.dev>
In-Reply-To: <67760.patch.fddc35fcdaca@nixpkgs.nixlore.dev>
References: <67760@nixpkgs.nixlore.dev> <67760.patch.fddc35fcdaca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67760#discussion_r319495421
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6187,6 +6187,8 @@ in {
>    runway-python = callPackage ../development/python-modules/runway-python { };
>  
>    pyprof2calltree = callPackage ../development/python-modules/pyprof2calltree { };
> +
> +  opentracing = callPackage ../development/python-modules/opentracing { };

I realise some may be in the wrong place but I believe this file should be in alphabetical order

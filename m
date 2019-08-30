From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.opentracing: init at 2.2.0
Date: Fri, 30 Aug 2019 13:29:18 +0000
Message-ID: <67760.rc319512265@nixpkgs.nixlore.dev>
In-Reply-To: <67760.rc319495421@nixpkgs.nixlore.dev>
References: <67760@nixpkgs.nixlore.dev> <67760.rc319495421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67760#discussion_r319512265
X-GitHub-Login: multun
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

it's so damn far from alphabetical order that's not useful anyway. I recently found something like 3 or 4 potential insertion points for some new package.

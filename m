From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termtosvg: init at 0.3.0
Date: Thu, 05 Jul 2018 23:22:44 +0000
Message-ID: <43069.rc200514750@nixpkgs.nixlore.dev>
In-Reply-To: <43069.patch.c48437ae9c14@nixpkgs.nixlore.dev>
References: <43069@nixpkgs.nixlore.dev> <43069.patch.c48437ae9c14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43069#discussion_r200514750
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18413,6 +18413,10 @@ with pkgs;
>      vte = gnome3.vte-ng;
>    };
>  
> +  termtosvg = callPackage ../tools/misc/termtosvg {
> +    inherit (python3Packages) buildPythonApplication svgwrite pyte mock unittest2;

Drop this line.

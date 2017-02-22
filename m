From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.snakeviz: init at 0.4.1
Date: Wed, 22 Feb 2017 12:25:59 +0000
Message-ID: <23061.rc102450025@nixpkgs.nixlore.dev>
In-Reply-To: <23061.rc102354121@nixpkgs.nixlore.dev>
References: <23061@nixpkgs.nixlore.dev> <23061.rc102354121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23061#discussion_r102450025
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -32086,6 +32086,26 @@ EOF
>  
>    treq = callPackage ../development/python-modules/treq { };
>  
> +  snakeviz = buildPythonPackage rec {

Done did it. 

Where is this policy documented? I want to see if I just missed this or if it should be moved somewhere more prominent in the nixpkgs manual.

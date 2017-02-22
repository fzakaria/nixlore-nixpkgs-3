From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.snakeviz: init at 0.4.1
Date: Wed, 22 Feb 2017 12:39:36 +0000
Message-ID: <23061.rc102452385@nixpkgs.nixlore.dev>
In-Reply-To: <23061.rc102354121@nixpkgs.nixlore.dev>
References: <23061@nixpkgs.nixlore.dev> <23061.rc102354121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23061#discussion_r102452385
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -32086,6 +32086,26 @@ EOF
>  
>    treq = callPackage ../development/python-modules/treq { };
>  
> +  snakeviz = buildPythonPackage rec {

This wasn't documented yet. I've [just updated](https://github.com/NixOS/nixpkgs/commit/026cfee6b0dce860841d85b8a50a00e944cf59a2) the Nixpkgs manual to include it

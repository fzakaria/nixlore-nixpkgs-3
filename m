From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csscompressor: init at 0.9.4
Date: Sun, 16 Apr 2017 08:32:54 +0000
Message-ID: <24946.rc111680611@nixpkgs.nixlore.dev>
In-Reply-To: <24946.patch.be147123f057@nixpkgs.nixlore.dev>
References: <24946@nixpkgs.nixlore.dev> <24946.patch.be147123f057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24946#discussion_r111680611
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2524,6 +2524,23 @@ in {
>      doCheck = false; # lazy packager
>    };
>  
> +  csscompressor = buildPythonPackage rec {

Please put this expression into a separate file in `./pkgs/development/python-modules`

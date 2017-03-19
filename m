From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libnacl: init at 1.5.0
Date: Sun, 19 Mar 2017 09:52:09 +0000
Message-ID: <24020.rc106802379@nixpkgs.nixlore.dev>
In-Reply-To: <24020.rc106789703@nixpkgs.nixlore.dev>
References: <24020@nixpkgs.nixlore.dev> <24020.rc106789703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24020#discussion_r106802379
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13867,6 +13867,30 @@ in {
>      clblas = pkgs.clblas-cuda;
>    };
>  
> +    libnacl = buildPythonPackage rec {
> +    name = "libnacl-${version}";
> +    version = "1.5.0";
> +
> +    src = pkgs.fetchurl {

Done, it will be included in next push.

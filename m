From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AntTweakBar: init at 1.16
Date: Sat, 03 Feb 2018 11:22:04 +0000
Message-ID: <34540.rc165812168@nixpkgs.nixlore.dev>
In-Reply-To: <34540.rc165810627@nixpkgs.nixlore.dev>
References: <34540@nixpkgs.nixlore.dev> <34540.rc165810627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34540#discussion_r165812168
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/AntTweakBar/default.nix b/pkgs/development/libraries/AntTweakBar/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +      A small and easy-to-use C/C++ library that allows to quickly add a light
> +      and intuitive graphical user interface into graphic applications based on OpenGL
> +      (compatibility and core profiles), DirectX 9, DirectX 10 or DirectX 11
> +      to interactively tweak parameters on-screen
> +    '';
> +    homepage = http://anttweakbar.sourceforge.net/;
> +    license = stdenv.lib.licenses.zlib;
> +    maintainers = stdenv.lib.maintainers.razvan;

@7c6f434c Darn, and I thought I was being smart about it by making it non-list :( Makes sense though to be a list

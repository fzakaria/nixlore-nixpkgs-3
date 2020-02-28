From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Fri, 28 Feb 2020 06:44:06 +0000
Message-ID: <81207.rc385531146@nixpkgs.nixlore.dev>
In-Reply-To: <81207.patch.276bfbc17e88@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev> <81207.patch.276bfbc17e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#discussion_r385531146
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -11,22 +11,24 @@
>  , intltool
>  , wmctrl
>  , xvfb_run
> +, librsvg
>  }:
>  
> -python27Packages.buildPythonApplication rec  {
> +python36Packages.buildPythonApplication rec  {

why python36 and not the default `python3Packages` which uses 3.7?

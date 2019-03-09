From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyext: 0.6 -> 0.8
Date: Sat, 09 Mar 2019 18:41:42 +0000
Message-ID: <57128.rc264009838@nixpkgs.nixlore.dev>
In-Reply-To: <57128.rc264005820@nixpkgs.nixlore.dev>
References: <57128@nixpkgs.nixlore.dev> <57128.rc264005820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57128#discussion_r264009838
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyext/default.nix b/pkgs/development/python-modules/pyext/default.nix
> @@ -1,15 +1,20 @@
> [...]
>      pname = "pyext";
> -    version = "0.6";
> +    version = "0.8";
>  
> -    src = fetchPypi {
> -      inherit pname version;
> -      sha256 = "6c406cf71b991e1fc5a7f963d3a289525bce5e7ad1c43b697d9f5223185fcaef";
> +    src = fetchFromGitHub {

> Code author stopped uploading to PyPi or tagging releases properly.

Right :+1: 

Can you add a comment with that?

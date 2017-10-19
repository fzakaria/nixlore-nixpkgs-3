From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.python-fontconfig: init at 0.5.1
Date: Thu, 19 Oct 2017 12:37:33 +0000
Message-ID: <30576.rc145686046@nixpkgs.nixlore.dev>
In-Reply-To: <30576.patch.8656a3dcc03e@nixpkgs.nixlore.dev>
References: <30576@nixpkgs.nixlore.dev> <30576.patch.8656a3dcc03e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30576#discussion_r145686046
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5538,6 +5538,24 @@ in {
>      };
>    };
>  
> +  fontconfig = buildPythonPackage rec {
> +    name = "Python-fontconfig-0.5.1";
> +
> +    src = pkgs.fetchurl {

fetchPypi

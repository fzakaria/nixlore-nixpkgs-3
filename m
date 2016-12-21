From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Worldengine
Date: Wed, 21 Dec 2016 14:06:05 +0000
Message-ID: <21321.rc93442771@nixpkgs.nixlore.dev>
In-Reply-To: <21321.rc93435384@nixpkgs.nixlore.dev>
References: <21321@nixpkgs.nixlore.dev> <21321.rc93435384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21321#discussion_r93442771
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -27805,6 +27805,36 @@ in {
>      };
>    };
>  
> +  worldengine = buildPythonPackage rec {

Ok, but I wanted to add the [gui application](https://github.com/Mindwerks/worldengine-gui/) that depends on this on the near future, so it's a library too. Should I move it anyway? Also, where does this belong? applications/misc?

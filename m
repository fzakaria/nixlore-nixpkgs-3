From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Worldengine
Date: Fri, 23 Dec 2016 23:50:17 +0000
Message-ID: <21321.rc93808697@nixpkgs.nixlore.dev>
In-Reply-To: <21321.rc93435384@nixpkgs.nixlore.dev>
References: <21321@nixpkgs.nixlore.dev> <21321.rc93435384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21321#discussion_r93808697
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -27805,6 +27805,36 @@ in {
>      };
>    };
>  
> +  worldengine = buildPythonPackage rec {

no in this case it is ok, to have it in pythonPackages.

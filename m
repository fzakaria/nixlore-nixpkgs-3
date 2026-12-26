From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: relax flit-core build requirement
Date: Sat, 26 Dec 2026 21:06:44 +0000
Message-ID: <607507.rc5062803199@nixpkgs.nixlore.dev>
In-Reply-To: <607507.rc5062799446@nixpkgs.nixlore.dev>
References: <607507@nixpkgs.nixlore.dev> <607507.rc5062799446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607507#discussion_r5062803199
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doitlive/package.nix b/pkgs/by-name/do/doitlive/package.nix
> @@ -28,6 +28,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    build-system = with python3Packages; [ flit-core ];
>  
> +  pythonRelaxBuildSystem = [ "flit-core" ];

Yes!!

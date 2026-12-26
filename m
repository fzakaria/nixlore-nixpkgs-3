From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: relax flit-core build requirement
Date: Sat, 26 Dec 2026 21:05:47 +0000
Message-ID: <607507.rc5062799446@nixpkgs.nixlore.dev>
In-Reply-To: <607507.patch.661544450763@nixpkgs.nixlore.dev>
References: <607507@nixpkgs.nixlore.dev> <607507.patch.661544450763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607507#discussion_r5062799446
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doitlive/package.nix b/pkgs/by-name/do/doitlive/package.nix
> @@ -28,6 +28,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    build-system = with python3Packages; [ flit-core ];
>  
> +  pythonRelaxBuildSystem = [ "flit-core" ];

Huh this is new!

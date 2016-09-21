From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subtitleeditor: 0.52.1 -> 0.53.0
Date: Wed, 21 Sep 2016 09:09:14 +0000
Message-ID: <18787.rc79789909@nixpkgs.nixlore.dev>
In-Reply-To: <18787.patch.c212ad163052@nixpkgs.nixlore.dev>
References: <18787@nixpkgs.nixlore.dev> <18787.patch.c212ad163052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18787#discussion_r79789909
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/subtitleeditor/default.nix b/pkgs/applications/video/subtitleeditor/default.nix
> @@ -35,20 +38,11 @@ stdenv.mkDerivation rec {
>      isocodes
>    ];
>  
> -  NIX_CFLAGS_COMPILE = "-std=c++11 -DDEBUG";
> -
>    enableParallelBuilding = true;
>  
> -  doCheck = true;

Why disable?

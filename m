From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages: pafy 0.5.0 -> 0.5.2
Date: Thu, 15 Sep 2016 19:48:37 +0000
Message-ID: <18635.rc79046532@nixpkgs.nixlore.dev>
In-Reply-To: <18635.patch.03eb5317656b@nixpkgs.nixlore.dev>
References: <18635@nixpkgs.nixlore.dev> <18635.patch.03eb5317656b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18635#discussion_r79046532
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -28490,15 +28490,16 @@ in modules // {
>  
>    mps-youtube = buildPythonPackage rec {
>      name = "mps-youtube-${version}";
> -    version = "0.2.6";
> +    version = "0.2.7.1";

This also is present in #18636. We usually have one PR with multiple commits.

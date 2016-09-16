From: "odi" <odi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages: pafy 0.5.0 -> 0.5.2
Date: Fri, 16 Sep 2016 09:21:25 +0000
Message-ID: <18635.rc79133975@nixpkgs.nixlore.dev>
In-Reply-To: <18635.rc79046532@nixpkgs.nixlore.dev>
References: <18635@nixpkgs.nixlore.dev> <18635.rc79046532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18635#discussion_r79133975
X-GitHub-Login: odi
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

I have changed this pull request that the content of the request fits to the title. Please reopen the pull request #18636.

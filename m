From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfsapi: 0.4.5-pre -> 0.4.2.post1
Date: Fri, 11 Aug 2017 19:00:38 +0000
Message-ID: <28166.rc132761901@nixpkgs.nixlore.dev>
In-Reply-To: <28166.patch.f77825618f54@nixpkgs.nixlore.dev>
References: <28166@nixpkgs.nixlore.dev> <28166.patch.f77825618f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28166#discussion_r132761901
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6648,14 +6648,14 @@ in {
>  
>    ipfsapi = buildPythonPackage rec {
>      name = "ipfsapi-${version}";
> -    version = "0.4.5-pre";
> +    version = "0.4.2.post1";

The release tag needs to be pushed to github, but it's already on pypi:
https://pypi.python.org/pypi/ipfsapi/0.4.2.post1

also see https://github.com/ipfs/py-ipfs-api/pull/105

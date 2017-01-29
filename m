From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [wip] Proposal/fetchpypi generalized fetching from pypi
Date: Sun, 29 Jan 2017 19:34:41 +0000
Message-ID: <22257.rc98360982@nixpkgs.nixlore.dev>
In-Reply-To: <22257.rc98358561@nixpkgs.nixlore.dev>
References: <22257@nixpkgs.nixlore.dev> <22257.rc98358561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22257#discussion_r98360982
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -386,6 +386,10 @@ rec {
>    ];
>  
>    # Python PyPI mirrors
> +  
> +  pypiio = [
> +    https://pypi.io/packages/
> +  ];
>    pypi = [

different root base url, the pypi mirror is having a bad starting segment not useful for the different types

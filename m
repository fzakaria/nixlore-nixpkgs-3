From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral: unstable 2019-08-30 -> 817, olm: cmake+clean
Date: Mon, 13 Jan 2020 01:01:09 +0000
Message-ID: <76767.rc365625931@nixpkgs.nixlore.dev>
In-Reply-To: <76767.patch.1e3ac8909517@nixpkgs.nixlore.dev>
References: <76767@nixpkgs.nixlore.dev> <76767.patch.1e3ac8909517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76767#discussion_r365625931
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/spectral/default.nix b/pkgs/applications/networking/instant-messengers/spectral/default.nix
> @@ -14,19 +14,17 @@ let qtkeychain-qt5 = qtkeychain.override {
> [...]
> -  version = "unstable-2020-01-06";
> +  version = "817";
>  
>    src = fetchgit {
>      url = "https://gitlab.com/b0/spectral.git";
> -    rev = "23237d0cb27a0b15c8e81c0e2311cc897302e6ba";
> -    sha256 = "11jfq97fa90r8wrahb6aasvmi7k7hr61lqgnbknsr9akn4wgvrh8";
> +    rev = "refs/tags/${version}";

```
fatal: empty string is not a valid pathspec. please use . instead if you meant to match all paths
Unable to checkout refs/tags/ref/tags/817 from https://gitlab.com/spectral-im/spectral.git.
```

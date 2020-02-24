From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.feedgenerator: 1.9 -> 1.9.1
Date: Mon, 24 Feb 2020 20:03:06 +0000
Message-ID: <80946.rc383484943@nixpkgs.nixlore.dev>
In-Reply-To: <80946.patch.e3faa716fdfe@nixpkgs.nixlore.dev>
References: <80946@nixpkgs.nixlore.dev> <80946.patch.e3faa716fdfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80946#discussion_r383484943
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feedgenerator/default.nix b/pkgs/development/python-modules/feedgenerator/default.nix
> @@ -17,7 +17,7 @@ buildPythonPackage rec {
>  
>    meta = with stdenv.lib; {
>      description = "Standalone version of django.utils.feedgenerator, compatible with Py3k";
> -    homepage = https://github.com/dmdm/feedgenerator-py3k.git;
> +    homepage = "https://github.com/dmdm/feedgenerator-py3k.git";

```suggestion
    homepage = "https://github.com/getpelican/feedgeneratorgit";
```

According to pypi (https://pypi.org/project/feedgenerator/), this should be https://github.com/getpelican/feedgenerator

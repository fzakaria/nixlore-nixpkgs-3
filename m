From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix redirected urls (again)
Date: Wed, 25 Mar 2020 20:18:17 +0000
Message-ID: <82993.rc398142102@nixpkgs.nixlore.dev>
In-Reply-To: <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
References: <82993@nixpkgs.nixlore.dev> <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82993#discussion_r398142102
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moviepy/default.nix b/pkgs/development/python-modules/moviepy/default.nix
> @@ -45,7 +45,7 @@ buildPythonPackage rec {
>  
>    meta = with stdenv.lib; {
>      description = "Video editing with Python";
> -    homepage = http://zulko.github.io/moviepy/;
> +    homepage = https://zulko.github.io/moviepy/;

```suggestion
    homepage = "https://zulko.github.io/moviepy/";
```

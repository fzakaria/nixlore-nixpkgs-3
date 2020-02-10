From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnow: init at 0.7.14
Date: Mon, 10 Feb 2020 19:12:53 +0000
Message-ID: <79687.rc377261352@nixpkgs.nixlore.dev>
In-Reply-To: <79687.patch.13ca17f026de@nixpkgs.nixlore.dev>
References: <79687@nixpkgs.nixlore.dev> <79687.patch.13ca17f026de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79687#discussion_r377261352
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4908,6 +4908,9 @@ in {
>  
>    pyshp = callPackage ../development/python-modules/pyshp { };
>  
> +  pysnow = callPackage ../development/python-modules/pysnow { };
> +
> +

extra line
```suggestion
```

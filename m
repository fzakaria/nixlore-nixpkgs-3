From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 1.21.0 -> 2.4.0
Date: Wed, 27 May 2020 16:16:18 +0000
Message-ID: <88456.rc431270053@nixpkgs.nixlore.dev>
In-Reply-To: <88456.patch.4cbca43e63a5@nixpkgs.nixlore.dev>
References: <88456@nixpkgs.nixlore.dev> <88456.patch.4cbca43e63a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88456#discussion_r431270053
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit/default.nix b/pkgs/development/python-modules/pre-commit/default.nix
> @@ -15,16 +15,17 @@
>  
>  buildPythonPackage rec {
>    pname = "pre-commit";
> -  version = "1.21.0";
> +  version = "2.4.0";

```suggestion
  version = "2.4.0";
  disabled = isPy27;
```

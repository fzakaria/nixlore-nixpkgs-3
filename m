From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Wed, 13 Jun 2018 14:58:01 +0000
Message-ID: <41894.rc195116666@nixpkgs.nixlore.dev>
In-Reply-To: <41894.patch.cd2faa3bdb31@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev> <41894.patch.cd2faa3bdb31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#discussion_r195116666
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
> @@ -24,11 +24,11 @@
>  
>  buildPythonPackage rec {
>    pname = "notebook";
> -  version = "5.4.1";
> +  version = "5.5.0";

This breaks the build:

```
ERROR: Failure: ImportError (No module named selenium.webdriver.common.by)
```

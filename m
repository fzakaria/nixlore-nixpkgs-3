From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kconfiglib: init at 10.36.0
Date: Thu, 24 Jan 2019 14:23:22 +0000
Message-ID: <54537.rc250624134@nixpkgs.nixlore.dev>
In-Reply-To: <54537.patch.8b822e55d763@nixpkgs.nixlore.dev>
References: <54537@nixpkgs.nixlore.dev> <54537.patch.8b822e55d763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54537#discussion_r250624134
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -418,6 +418,8 @@ in {
>  
>    jwcrypto = callPackage ../development/python-modules/jwcrypto { };
>  
> +  Kconfiglib = callPackage ../development/python-modules/Kconfiglib { };

```suggestion
  kconfiglib = callPackage ../development/python-modules/kconfiglib { };
```

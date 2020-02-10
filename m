From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] b2sdk: Add b2sdk python module.
Date: Mon, 10 Feb 2020 09:46:26 +0000
Message-ID: <78116.rc376955693@nixpkgs.nixlore.dev>
In-Reply-To: <78116.patch.40d0e9ae2e73@nixpkgs.nixlore.dev>
References: <78116@nixpkgs.nixlore.dev> <78116.patch.40d0e9ae2e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78116#discussion_r376955693
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -466,6 +466,8 @@ in {
>  
>    azure-multiapi-storage = callPackage ../development/python-modules/azure-multiapi-storage { };
>  
> +	b2sdk = callPackage ../development/python-modules/b2sdk {};

```suggestion
  b2sdk = callPackage ../development/python-modules/b2sdk {};
```

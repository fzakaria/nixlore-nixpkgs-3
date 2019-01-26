From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lip: init at 1.1.0
Date: Sat, 26 Jan 2019 14:00:30 +0000
Message-ID: <52944.rc251200100@nixpkgs.nixlore.dev>
In-Reply-To: <52944.r196788834@nixpkgs.nixlore.dev>
References: <52944@nixpkgs.nixlore.dev> <52944.r196788834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52944#discussion_r251200100
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2043,6 +2043,8 @@ with pkgs;
>  
>    certstrap = callPackage ../tools/security/certstrap { };
>  
> +  cfn_flip = callPackage ../development/tools/cfn_flip { };

```suggestion
  cfn-flip = callPackage ../development/tools/admin/cfn-flip { };
```

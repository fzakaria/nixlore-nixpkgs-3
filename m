From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udocker: init at 1.1.1
Date: Thu, 01 Feb 2018 12:56:41 +0000
Message-ID: <34493.rc165347649@nixpkgs.nixlore.dev>
In-Reply-To: <34493.patch.b2cf8cff7d43@nixpkgs.nixlore.dev>
References: <34493@nixpkgs.nixlore.dev> <34493.patch.b2cf8cff7d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34493#discussion_r165347649
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17453,6 +17453,8 @@ with pkgs;
>    testssl = callPackage ../applications/networking/testssl { };
>  
>    umurmur = callPackage ../applications/networking/umurmur { };
> +  
> +  udocker = callPackage ../applications/virtualization/udocker { };

You can use `pythonPackages.callPackage` here

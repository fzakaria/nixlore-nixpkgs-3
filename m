From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add 0.12.0
Date: Fri, 13 Jan 2017 11:41:04 +0000
Message-ID: <21854.rc95981017@nixpkgs.nixlore.dev>
In-Reply-To: <21854.patch.4571fd19c852@nixpkgs.nixlore.dev>
References: <21854@nixpkgs.nixlore.dev> <21854.patch.4571fd19c852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21854#discussion_r95981017
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13733,6 +13753,28 @@ in modules // {
>      };
>    });
>  
> +  mock20 = buildPythonPackage (rec {
> +    name = "mock-2.0.0";

we already have mock 2.0

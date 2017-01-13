From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add 0.12.0
Date: Fri, 13 Jan 2017 11:40:42 +0000
Message-ID: <21854.rc95980975@nixpkgs.nixlore.dev>
In-Reply-To: <21854.patch.4571fd19c852@nixpkgs.nixlore.dev>
References: <21854@nixpkgs.nixlore.dev> <21854.patch.4571fd19c852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21854#discussion_r95980975
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1025,6 +1025,26 @@ in modules // {
>      };
>    };
>  
> +  funcsigs1 = buildPythonPackage rec {
> +    name = "funcsigs-1.0.0";

We already have funcsigs 1.0.2, no need for adding 1.0.0

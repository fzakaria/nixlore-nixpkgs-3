From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add xdxf2slob tool and dependencies
Date: Mon, 26 Sep 2016 20:13:19 +0000
Message-ID: <18963.rc80562000@nixpkgs.nixlore.dev>
In-Reply-To: <18963.patch.e3760e5ade1d@nixpkgs.nixlore.dev>
References: <18963@nixpkgs.nixlore.dev> <18963.patch.e3760e5ade1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18963#discussion_r80562000
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22311,6 +22338,29 @@ in modules // {
>      };
>    };
>  
> +  slob = buildPythonPackage rec {
> +    name = "slob-20160304";

with the new guidelines this will be `name = "slob-unstable-2016-03-04";

https://github.com/NixOS/nixpkgs/blob/36f2dc56493757342e0c86c3df6431bce77eed31/doc/coding-conventions.xml#L260

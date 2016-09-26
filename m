From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add xdxf2slob tool and dependencies
Date: Mon, 26 Sep 2016 21:14:35 +0000
Message-ID: <18963.rc80574870@nixpkgs.nixlore.dev>
In-Reply-To: <18963.rc80562000@nixpkgs.nixlore.dev>
References: <18963@nixpkgs.nixlore.dev> <18963.rc80562000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18963#discussion_r80574870
X-GitHub-Login: rycee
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

Good point. I did this change for both `pythonPackages.slob` and the `xdxf2slob` packages since neither appears to have had proper releases.

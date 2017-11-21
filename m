From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.autoflake: init at 1.0
Date: Tue, 21 Nov 2017 19:35:52 +0000
Message-ID: <31879.rc152379849@nixpkgs.nixlore.dev>
In-Reply-To: <31879.patch.60691163d0fb@nixpkgs.nixlore.dev>
References: <31879@nixpkgs.nixlore.dev> <31879.patch.60691163d0fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31879#discussion_r152379849
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -511,6 +511,8 @@ with pkgs;
>      python3Packages = python34Packages;
>    };
>  
> +  autoflake = callPackage ../development/python-modules/autoflake { };

maybe:

```
pkgs/development/tools/analysis/
```

as a directory?

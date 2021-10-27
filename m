From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Wed, 27 Oct 2021 08:31:21 +0000
Message-ID: <82609.rc737231633@nixpkgs.nixlore.dev>
In-Reply-To: <82609.patch.2594b3910c43@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev> <82609.patch.2594b3910c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#discussion_r737231633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22874,6 +22874,12 @@ with pkgs;
>  
>    poly = callPackage ../data/fonts/poly { };
>  
> +  polychromatic = libsForQt5.callPackage ../applications/misc/polychromatic {
> +    inherit (pkgs) meson wrapGAppsHook;
> +    pythonPackages = python3Packages;
> +    inherit (python3Packages) buildPythonApplication;

```suggestion
```

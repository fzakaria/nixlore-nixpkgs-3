From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Sat, 04 Jun 2022 15:15:20 +0000
Message-ID: <82609.rc889568689@nixpkgs.nixlore.dev>
In-Reply-To: <82609.patch.2594b3910c43@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev> <82609.patch.2594b3910c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#discussion_r889568689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24528,6 +24528,10 @@ with pkgs;
>  
>    poly = callPackage ../data/fonts/poly { };
>  
> +  polychromatic = libsForQt5.callPackage ../applications/misc/polychromatic {
> +    inherit (pkgs) meson wrapGAppsHook;

```suggestion
```
That does not work? Thats unexpected.

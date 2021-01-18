From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] plasma-hud: init at 19.10.1
Date: Mon, 18 Jan 2021 19:35:36 +0000
Message-ID: <74085.rc559764276@nixpkgs.nixlore.dev>
In-Reply-To: <74085.patch.245bbd0747a9@nixpkgs.nixlore.dev>
References: <74085@nixpkgs.nixlore.dev> <74085.patch.245bbd0747a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74085#discussion_r559764276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13537,6 +13537,9 @@ in
>  
>    pyotherside = libsForQt5.callPackage ../development/libraries/pyotherside {};
>  
> +  plasma-hud = callPackage ../misc/plasma-hud/default.nix { };
> +
> +
>    re2 = callPackage ../development/libraries/re2 { };

```suggestion

  re2 = callPackage ../development/libraries/re2 { };
```

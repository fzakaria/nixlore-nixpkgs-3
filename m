From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guacamole: init at 0.9.14
Date: Thu, 12 Aug 2021 10:18:54 +0000
Message-ID: <48140.rc687581781@nixpkgs.nixlore.dev>
In-Reply-To: <48140.patch.0743de9ecb0d@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev> <48140.patch.0743de9ecb0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140#discussion_r687581781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13831,6 +13831,8 @@ in
>  
>    gofish = callPackage ../servers/gopher/gofish { };
>  
> +  guacamole = callPackage ../servers/guacamole { pango = gnome2.pango; };

```suggestion
  guacamole = callPackage ../servers/guacamole {
    pango = gnome2.pango;
  };
```

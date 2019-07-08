From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opera: 60.0.3255.170 -> 62.0.3331.43
Date: Mon, 08 Jul 2019 22:57:06 +0000
Message-ID: <64439.rc301333618@nixpkgs.nixlore.dev>
In-Reply-To: <64439.patch.87bc26169b19@nixpkgs.nixlore.dev>
References: <64439@nixpkgs.nixlore.dev> <64439.patch.87bc26169b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64439#discussion_r301333618
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/opera/default.nix b/pkgs/applications/networking/browsers/opera/default.nix
> @@ -40,9 +41,10 @@
>  let
>  
>    mirror = https://get.geo.opera.com/pub/opera/desktop;
> -  version = "60.0.3255.170";
> +  pname = "opera";
> +  version = "62.0.3331.43";

```suggestion
```

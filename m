From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qtikz: unstable-20161122 -> 0.12
Date: Wed, 05 Jun 2019 21:16:14 +0000
Message-ID: <62733.rc290938394@nixpkgs.nixlore.dev>
In-Reply-To: <62733.rc290822514@nixpkgs.nixlore.dev>
References: <62733@nixpkgs.nixlore.dev> <62733.rc290822514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62733#discussion_r290938394
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ktikz/default.nix b/pkgs/applications/graphics/ktikz/default.nix
> @@ -8,18 +9,24 @@
>  # See historical versions of this file for building ktikz with KDE4.
>  
>  stdenv.mkDerivation rec {
> -  version = "unstable-20161122";
> +  version = "0.12";
>    name = "qtikz-${version}";

Thanks, will be updated.
As for the name, all I can do is quote https://github.com/fhackenberger/ktikz/blob/master/INSTALL
```

Install the Qt-only (qtikz) application (using qmake):
------------------------------------------------------
[...]

Install the KDE (ktikz) application and the KPart (using cmake):
----------------------------------------------------------------
```
the final binary is named qtikz.

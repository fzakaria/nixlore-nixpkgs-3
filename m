From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 16:56:46 +0000
Message-ID: <75435.rc426282202@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.c7c90540dddf@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.c7c90540dddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426282202
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
> @@ -1,41 +1,30 @@
> [...]
> -    libfprint = fetchurl {
> -      url = "https://gitlab.freedesktop.org/libfprint/libfprint/uploads/aff93e9921d1cff53d7c070944952ff9/libfprint-${version}.tar.xz";
> -      sha256 = "0v84pd12v016m8iimhq39fgzamlarqccsr7d98cvrrwrzrgcixrd";
> -    };
> -  }.${pname};
> +  pname = "libfprint";
> +  version = "1.90.1";
> +

> Removing /nix/store/n110wj82kgnmx1ang2zpadp1w9bhrr33-libfprint-1.90.1/share/gtk-doc


```suggestion

  outputs = [ "out" "devdoc" ];

```

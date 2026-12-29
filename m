From: "xfnw" <xfnw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretls: drop
Date: Tue, 29 Dec 2026 01:37:05 +0000
Message-ID: <608741.rc5080827389@nixpkgs.nixlore.dev>
In-Reply-To: <608741.patch.b8c97223e32e@nixpkgs.nixlore.dev>
References: <608741@nixpkgs.nixlore.dev> <608741.patch.b8c97223e32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608741#discussion_r5080827389
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229013705.AlmzUzskgRfk3C7xQOINU-MSwk2KI8viF50S-fLH38c@z>

> diff --git a/pkgs/by-name/ca/catgirl/package.nix b/pkgs/by-name/ca/catgirl/package.nix
> @@ -2,7 +2,7 @@
>    ctags,
>    fetchurl,
>    lib,
> -  libretls,
> +  libressl,
>    openssl,

```suggestion
```
using both openssl and libressl in the same package is a bit silly

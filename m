From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025-final -> 2026.20261101
Date: Sun, 20 Dec 2026 20:44:18 +0000
Message-ID: <582441.rc4994925596@nixpkgs.nixlore.dev>
In-Reply-To: <582441.patch.d84912bf2bcb@nixpkgs.nixlore.dev>
References: <582441@nixpkgs.nixlore.dev> <582441.patch.d84912bf2bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582441#discussion_r4994925596
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -132,28 +131,26 @@ let
> [...]
> -    # };
> -
> -    # 2025.2 update
> +    # initial TeX Live 2026 release
>      src = fetchurl {
> -      url = "https://github.com/TeX-Live/texlive-source/archive/refs/tags/svn74917.tar.gz";
> -      hash = "sha256-QgUN5LOFeD6Jt0ENF6Uwi516D8PH+TXZ+MCO8bCTHqE=";
> +      url = "mirror://texhistoric/systems/texlive/${year}/texlive-${year}0301-source.tar.xz";

```suggestion
      url = "https://github.com/TeX-Live/texlive-source/archive/refs/heads/tags/texlive-2026.1.tar.gz";
```

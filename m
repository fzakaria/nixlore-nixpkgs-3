From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-live-desktop: 2.1.0 -> 2.3.2
Date: Wed, 29 Apr 2020 20:28:54 +0000
Message-ID: <85646.rc417591401@nixpkgs.nixlore.dev>
In-Reply-To: <85646.patch.11a9fbe52839@nixpkgs.nixlore.dev>
References: <85646@nixpkgs.nixlore.dev> <85646.patch.11a9fbe52839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85646#discussion_r417591401
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
> @@ -2,12 +2,12 @@
> [...]
> -  version = "2.1.0";
> +  version = "2.2.4";
>    name = "${pname}-${version}";
>  
>    src = fetchurl {
>      url = "https://github.com/LedgerHQ/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";
> -    sha256 = "1ywvdqmq8asczhmvc6ai2v6di1f5q19x3ygqlinwz8d1hrj3496r";
> +    sha256 = "0ymn7jp14jaj3v4yj32kyxic47qa87rbngkdld1p977g7zg2pc86";

```suggestion
    sha256 = "0xd3w564zij614ajg57n1qlvz0hd9l7219qxx81ai6b02b9a5g9h";
```

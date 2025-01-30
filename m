From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkos: 2.2.7 -> 5.1.1
Date: Thu, 30 Jan 2025 18:56:15 +0000
Message-ID: <378092.rc1936133372@nixpkgs.nixlore.dev>
In-Reply-To: <378092.r2584778687@nixpkgs.nixlore.dev>
References: <378092@nixpkgs.nixlore.dev> <378092.r2584778687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378092#discussion_r1936133372
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250130185615.foE5gsiisT1_X9xbzkFFhdj0mfHLjpT32_ZTL4Cy1m0@z>

> diff --git a/pkgs/applications/blockchains/snarkos/default.nix b/pkgs/applications/blockchains/snarkos/default.nix
> @@ -1,62 +1,30 @@
> [...]
> -  version = "2.2.7";
> +  version = "3.2.0";
>  
>    src = fetchFromGitHub {
> -    owner = "AleoHQ";
> +    owner = "ProvableHQ";
>      repo = "snarkOS";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```

Please use `tag` instead of `rev`.

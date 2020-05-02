From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.8.1 -> 0.8.2
Date: Sat, 02 May 2020 06:05:05 +0000
Message-ID: <86538.rc418918495@nixpkgs.nixlore.dev>
In-Reply-To: <86538.patch.922a4c630ce7@nixpkgs.nixlore.dev>
References: <86538@nixpkgs.nixlore.dev> <86538.patch.922a4c630ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86538#discussion_r418918495
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/clightning.nix b/pkgs/applications/blockchains/clightning.nix
> @@ -4,11 +4,11 @@
> [...]
>    pname = "clightning";
> -  version = "0.8.1";
> +  version = "0.8.2";
>  
>    src = fetchurl {
>      url = "https://github.com/ElementsProject/lightning/releases/download/v${version}/clightning-v${version}.zip";
> -    sha256 = "079d3yx7yr7qrilqgaayvn18lxl8h6a1gwwbsgm5xsyxj4vdlz7r";
> +    sha256 = "1w5l3r3pnhnwz3x7mjgd69cw9a18fpyjwj7kmfka7cf9hdgcwp9x";

```suggestion
    sha256 = "3d5dce5e83c9b1a3a6abf3482efd7528a8c45932edc97afaf8dc427b471eb4f0";
```

I've verified this hash matches the one signed with Lisa's key (who I've verified over Signal), other signatures look valid as well and match the ones in my keychain from previous versions.

From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corerad: 0.1.9 -> 0.2.1
Date: Fri, 07 Feb 2020 05:11:18 +0000
Message-ID: <79409.rc376217144@nixpkgs.nixlore.dev>
In-Reply-To: <79409.patch.1173d29989aa@nixpkgs.nixlore.dev>
References: <79409@nixpkgs.nixlore.dev> <79409.patch.1173d29989aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79409#discussion_r376217144
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/corerad/default.nix b/pkgs/tools/networking/corerad/default.nix
> @@ -2,18 +2,18 @@
>  
>  buildGoModule rec {
>    pname = "corerad";
> -  version = "0.1.9";
> +  version = "0.2.0";
>  
>    goPackagePath = "github.com/mdlayher/corerad";

```suggestion
```

Unused by `buildGoModule`.

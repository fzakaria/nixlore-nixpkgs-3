From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgproxy: 3.31.3 -> 4.0.27
Date: Fri, 18 Dec 2026 20:17:15 +0000
Message-ID: <602512.rc4982786954@nixpkgs.nixlore.dev>
In-Reply-To: <602512.patch.67e5632921ee@nixpkgs.nixlore.dev>
References: <602512@nixpkgs.nixlore.dev> <602512.patch.67e5632921ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602512#discussion_r4982786954
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218201715.pF8V_oY8HUZtGwrBkYj3XQERyGs-02DomTyV99lwH5o@z>

> diff --git a/pkgs/by-name/im/imgproxy/package.nix b/pkgs/by-name/im/imgproxy/package.nix
> @@ -7,20 +7,22 @@
> [...]
> +    hash = "sha256-ntusd/zzBDK/ZRBOtW15xKpe1QJAOsVEgUknIBd+77A=";
>      rev = "v${finalAttrs.version}";
>    };
>  
> -  vendorHash = "sha256-coHlsBh+ujEU9D/RloONAl+TDaxEJMdvvaNEuWe4SP8=";
> +  vendorHash = "sha256-QULisDX3GLXmSFXElg+sJ3+tHbn0PvPkXJzClf97y+8=";
>  
>    __darwinAllowLocalNetworking = true;

```suggestion
```
is no longer needed after disabling the tests I assume?

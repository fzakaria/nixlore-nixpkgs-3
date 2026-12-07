From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 23:04:17 +0000
Message-ID: <598757.rc4833359935@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.0f830e55b0b1@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.0f830e55b0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4833359935
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207230417.TWMZNMIepIriRtGe3t9rWwsrsAuj-CX5j7o3BncUKbw@z>

> diff --git a/pkgs/by-name/li/libdivide/package.nix b/pkgs/by-name/li/libdivide/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-caEHdgSW3I0onp/XErXtduckpFCXwrcCvMctdtJKfh8=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    description = "Fast integer division by constants";
> +    homepage = "https://github.com/ridiculousfish/libdivide";

```suggestion
    homepage = "https://github.com/ridiculousfish/libdivide";
    changelog = "https://github.com/ridiculousfish/libdivide/releases/tag/${finalAttrs.src.tag}";
```

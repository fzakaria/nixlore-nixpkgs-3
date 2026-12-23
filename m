From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Shr init
Date: Wed, 23 Dec 2026 15:01:20 +0000
Message-ID: <606407.rc5034329066@nixpkgs.nixlore.dev>
In-Reply-To: <606407.patch.d8d7c0949187@nixpkgs.nixlore.dev>
References: <606407@nixpkgs.nixlore.dev> <606407.patch.d8d7c0949187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606407#discussion_r5034329066
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shr/package.nix b/pkgs/by-name/sh/shr/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "shr";
> +  version = "0.1.0";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

This is redundant, `buildGoModule` enables `strictDeps` by default.

```suggestion
```

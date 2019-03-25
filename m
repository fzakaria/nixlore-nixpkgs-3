From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 20:30:50 +0000
Message-ID: <57611.rc268837356@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268837356
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -12,11 +12,12 @@
> [...]
>     significant advantages to rigorously distinguishing between build-time and
> -   run-time environments! This applies even when one is developing and
> -   deploying on the same machine. Nixpkgs is increasingly adopting the opinion
> -   that packages should be written with cross-compilation in mind, and nixpkgs
> -   should evaluate in a similar way (by minimizing cross-compilation-specific
> -   special cases) whether or not one is cross-compiling.
> +   run-time environments! Significant, because the benefits apply even when one
> +   is developing and deploying on the same machine. Nixpkgs is increasingly

```suggestion
   Nixpkgs is increasingly
```

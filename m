From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Thu, 26 Nov 2026 22:13:45 +0000
Message-ID: <527753.rc4713771348@nixpkgs.nixlore.dev>
In-Reply-To: <527753.patch.e3d64884cf8d@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev> <527753.patch.e3d64884cf8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#discussion_r4713771348
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installIconsHook.section.md b/doc/hooks/installIconsHook.section.md
> @@ -0,0 +1,213 @@
> [...]
> +```
> +:::
> +
> +:::{.example #exinstall-icons-hook-examples-detection}
> +# Installing icons with automatic detection
> +This hook can also detect name matches for icons as well.
> +
> +Imagine a package source directory with the following layout:

```suggestion
Given a package source directory with the following layout:
```

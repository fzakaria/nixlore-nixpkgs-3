From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Thu, 26 Nov 2026 22:15:11 +0000
Message-ID: <527753.rc4713779317@nixpkgs.nixlore.dev>
In-Reply-To: <527753.patch.e3d64884cf8d@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev> <527753.patch.e3d64884cf8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#discussion_r4713779317
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installIconsHook.section.md b/doc/hooks/installIconsHook.section.md
> @@ -0,0 +1,213 @@
> [...]
> +## Variables controlling `installIconsHook` {#install-icons-hook-variables}
> +
> +### `installIconsHook` Exclusive Variables {#install-icons-hook-exclusive-variables}
> +
> +#### `iconsToInstall` {#install-icons-hook-icons-to-install}
> +
> +An attribute set of icons to install, and the path to install them from.
> +This path is relative to the current working directory, usually [`sourceRoot`](#var-stdenv-sourceRoot).

```suggestion
An attribute set of icons to install, and the path to install them from.
The paths are relative to the current working directory, usually [`sourceRoot`](#var-stdenv-sourceRoot).
```

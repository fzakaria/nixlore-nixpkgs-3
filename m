From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.django-cms: 5.0.6 -> 5.1.3
Date: Fri, 18 Dec 2026 20:25:17 +0000
Message-ID: <600849.rc4982868473@nixpkgs.nixlore.dev>
In-Reply-To: <600849.patch.2e5b9e220539@nixpkgs.nixlore.dev>
References: <600849@nixpkgs.nixlore.dev> <600849.patch.2e5b9e220539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600849#discussion_r4982868473
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangocms-text/default.nix b/pkgs/development/python-modules/djangocms-text/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  django-cms,
> +  lxml,
> +  nh3,
> +  packaging,
> +  pillow,
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```

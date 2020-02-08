From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-gdkx11: restrict to versions below 4
Date: Sat, 08 Feb 2020 14:55:59 +0000
Message-ID: <79525.rc376714503@nixpkgs.nixlore.dev>
In-Reply-To: <79525.patch.3e1f60b63fae@nixpkgs.nixlore.dev>
References: <79525@nixpkgs.nixlore.dev> <79525.patch.3e1f60b63fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79525#discussion_r376714503
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -69,6 +69,8 @@ core-packages:
>  default-package-overrides:
>    # pandoc-2.9 does not accept the 0.3 version yet
>    - doclayout < 0.3
> +  # gtk 4 is still under development

```suggestion
  # gi-gdkx11-4.x requires gtk-4.x, which is still under development and not yet available in Nixpkgs
```

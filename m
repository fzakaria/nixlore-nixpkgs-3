From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepadqq: use qt5's mkDerivation
Date: Thu, 08 Aug 2019 13:42:41 +0000
Message-ID: <66324.rc312041551@nixpkgs.nixlore.dev>
In-Reply-To: <66324.patch.6b1d73f5e6da@nixpkgs.nixlore.dev>
References: <66324@nixpkgs.nixlore.dev> <66324.patch.6b1d73f5e6da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66324#discussion_r312041551
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/notepadqq/default.nix b/pkgs/applications/editors/notepadqq/default.nix
> @@ -13,7 +12,7 @@ in stdenv.mkDerivation {
>    };
>  
>    nativeBuildInputs = [
> -    pkgconfig which qttools
> +    pkgconfig which qttools wrapQtAppsHook

```suggestion
    pkgconfig which qttools
```

is added automatically

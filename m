From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: fix missing libatk-bridge-2.0.so.0
Date: Mon, 26 Nov 2018 18:03:21 +0000
Message-ID: <51060.rc236364866@nixpkgs.nixlore.dev>
In-Reply-To: <51060.patch.e7fd32d2f1de@nixpkgs.nixlore.dev>
References: <51060@nixpkgs.nixlore.dev> <51060.patch.e7fd32d2f1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51060#discussion_r236364866
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimage-run/default.nix b/pkgs/tools/package-management/appimage-run/default.nix
> @@ -66,6 +66,7 @@ buildFHSUserEnv {
>      dbus-glib
>      libav
>      atk
> +    at_spi2_atk

```suggestion
    at-spi2-atk
```
That's actually an alias to that if I remember correctly.

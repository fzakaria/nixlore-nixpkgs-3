From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Blink + dependencies: update 3.0.3 -> 3.2.0
Date: Tue, 10 Sep 2019 23:24:30 +0000
Message-ID: <68405.rc323003352@nixpkgs.nixlore.dev>
In-Reply-To: <68405.patch.5c62f526d5b3@nixpkgs.nixlore.dev>
References: <68405@nixpkgs.nixlore.dev> <68405.patch.5c62f526d5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68405#discussion_r323003352
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/blink/default.nix b/pkgs/applications/networking/instant-messengers/blink/default.nix
> @@ -1,22 +1,30 @@
>  { stdenv, fetchdarcs, pythonPackages, libvncserver, zlib
> -, gnutls, libvpx, makeDesktopItem }:
> +, gnutls, libvpx, makeDesktopItem, mkDerivationWith, wrapQtAppsHook }:

```suggestion
, gnutls, libvpx, makeDesktopItem, mkDerivationWith }:
```

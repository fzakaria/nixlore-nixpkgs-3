From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Mon, 01 Jun 2020 22:05:03 +0000
Message-ID: <88012.rc433515142@nixpkgs.nixlore.dev>
In-Reply-To: <88012.patch.aeaa93c7e705@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev> <88012.patch.aeaa93c7e705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#discussion_r433515142
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webbrowser/default.nix b/pkgs/applications/networking/browsers/webbrowser/default.nix
> @@ -0,0 +1,108 @@
> +{ stdenv, lib, fetchgit, makeDesktopItem, pkgconfig, makeWrapper
> +# Build
> +, python2, autoconf213, yasm, perl, ccache
> +, unzip, gnome2, gnum4
> +
> +# Runtime

```suggestion
```

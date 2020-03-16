From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Cross compilation fixes (march 2020)
Date: Mon, 16 Mar 2020 18:26:58 +0000
Message-ID: <81858.rc393229705@nixpkgs.nixlore.dev>
In-Reply-To: <81858.rc389360080@nixpkgs.nixlore.dev>
References: <81858@nixpkgs.nixlore.dev> <81858.rc389360080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81858#discussion_r393229705
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -89,6 +98,8 @@ stdenv.mkDerivation rec {
>      pkgconfig
>      python3
>      ruby
> +    glib

```suggestion
    glib # for gdbus-codegen
```

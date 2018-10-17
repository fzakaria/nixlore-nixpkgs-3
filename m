From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Wed, 17 Oct 2018 20:27:53 +0000
Message-ID: <48638.rc226082724@nixpkgs.nixlore.dev>
In-Reply-To: <48638.patch.a36e9b2047d8@nixpkgs.nixlore.dev>
References: <48638@nixpkgs.nixlore.dev> <48638.patch.a36e9b2047d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48638#discussion_r226082724
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdbusmenu-qt/default.nix b/pkgs/development/libraries/libdbusmenu-qt/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation {
>    meta = with stdenv.lib; {
>      description = "Provides a Qt implementation of the DBusMenu spec";
>      inherit homepage;
> -    maintainers = [ ];
>      inherit (qt4.meta) platforms;
> +    license = licenses.gpl2;

```suggestion
    license = licenses.lgpl2Plus;
```

According to the [COPYING file](https://bazaar.launchpad.net/~dbusmenu-team/libdbusmenu-qt/trunk/view/head:/COPYING) of the source

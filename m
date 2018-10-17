From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Wed, 17 Oct 2018 20:33:31 +0000
Message-ID: <48638.rc226084347@nixpkgs.nixlore.dev>
In-Reply-To: <48638.patch.a36e9b2047d8@nixpkgs.nixlore.dev>
References: <48638@nixpkgs.nixlore.dev> <48638.patch.a36e9b2047d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48638#discussion_r226084347
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdbusmenu-qt/qt-5.5.nix b/pkgs/development/libraries/libdbusmenu-qt/qt-5.5.nix
> @@ -19,5 +19,6 @@ stdenv.mkDerivation {
>      description = "Provides a Qt implementation of the DBusMenu spec";
>      maintainers = [ maintainers.ttuegel ];
>      inherit (qtbase.meta) platforms;
> +    license = licenses.gpl2;

```suggestion
    license = licenses.lgpl2Plus;
```

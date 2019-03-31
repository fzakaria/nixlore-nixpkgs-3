From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Sun, 31 Mar 2019 21:27:09 +0000
Message-ID: <58634.rc270685597@nixpkgs.nixlore.dev>
In-Reply-To: <58634.patch.7853a9a6ac9c@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.patch.7853a9a6ac9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270685597
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-terminal/default.nix b/pkgs/desktops/deepin/deepin-terminal/default.nix
> @@ -23,6 +24,7 @@ stdenv.mkDerivation rec {
>      vala
>      gettext
>      gobject-introspection # For setup hook

Vala has a setup hook now so you should try to remove this where you can.

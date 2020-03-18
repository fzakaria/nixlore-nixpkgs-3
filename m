From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: enable strictDeps
Date: Wed, 18 Mar 2020 13:47:24 +0000
Message-ID: <82786.rc394357632@nixpkgs.nixlore.dev>
In-Reply-To: <82786@nixpkgs.nixlore.dev>
References: <82786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82786#discussion_r394357632
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-api/default.nix b/pkgs/desktops/deepin/dde-api/default.nix
> @@ -43,28 +43,31 @@ buildGoPackage rec {
>      pkgconfig
>      deepin-gettext-tools # build
>      dbus-factory         # build
> -    go-dbus-factory      # needed
> -    go-gir-generator     # needed
> -    go-lib               # build
>      deepin.setupHook

@romildo please have a look.

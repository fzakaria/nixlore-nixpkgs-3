From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: enable strictDeps
Date: Wed, 18 Mar 2020 15:18:32 +0000
Message-ID: <82786.rc394426851@nixpkgs.nixlore.dev>
In-Reply-To: <82786@nixpkgs.nixlore.dev>
References: <82786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82786#discussion_r394426851
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-daemon/default.nix b/pkgs/desktops/deepin/dde-daemon/default.nix
> @@ -34,11 +34,8 @@ buildGoPackage rec {
>    nativeBuildInputs = [
>      pkgconfig
>      dbus-factory
> -    go-dbus-factory
> -    go-gir-generator
> -    go-lib

@romildo please have a look.

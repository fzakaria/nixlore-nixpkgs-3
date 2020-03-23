From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: enable strictDeps
Date: Mon, 23 Mar 2020 20:12:51 +0000
Message-ID: <82786.rc396728568@nixpkgs.nixlore.dev>
In-Reply-To: <82786@nixpkgs.nixlore.dev>
References: <82786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82786#discussion_r396728568
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/startdde/default.nix b/pkgs/desktops/deepin/startdde/default.nix
> @@ -28,15 +28,15 @@ buildGoPackage rec {
>      pkgconfig
>      dbus-factory
>      dde-api

`dde-api` should be listed in `buildInputs` also for compilation to succeed.

From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-enso-os-greeter: init at 0.2.1
Date: Sun, 12 Aug 2018 02:34:52 +0000
Message-ID: <44920.rc209441778@nixpkgs.nixlore.dev>
In-Reply-To: <44920.patch.2d1ecc482d12@nixpkgs.nixlore.dev>
References: <44920@nixpkgs.nixlore.dev> <44920.patch.2d1ecc482d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44920#discussion_r209441778
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm-enso-os-greeter/default.nix b/pkgs/applications/display-managers/lightdm-enso-os-greeter/default.nix
> @@ -0,0 +1,72 @@
> +{ stdenv, fetchgit, pkgconfig
> +, dbus, pcre, epoxy, libXdmcp, at-spi2-core, libxklavier, libxkbcommon, libpthreadstubs

These packages (2nd line) are just to resolve warnings(?) raised by pkgconfig. Seems to compile fine without them.

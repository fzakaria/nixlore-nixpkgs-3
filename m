From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 18 Apr 2017 20:48:55 +0000
Message-ID: <24986.rc112060260@nixpkgs.nixlore.dev>
In-Reply-To: <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r112060260
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,45 @@
> +{ gtk3, python3, hunspell, isocodes, libcanberra_gtk3, xorg.libxkbfile, libxkbcommon, python35Packages.pycairo, python35Packages.dbus-python, python35Packages.pygobject3, python35Packages.systemd, libudev, python35Packages.distutils_extra, gnome3.dconf, pkgconfig, xorg.libXtst

using dot operator here is invalid syntax. Just import python35Packages and xorg.

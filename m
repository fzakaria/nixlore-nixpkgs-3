From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.4.0 -> 0.5.0
Date: Tue, 26 Mar 2019 18:30:47 +0000
Message-ID: <58378.rc269256190@nixpkgs.nixlore.dev>
In-Reply-To: <58378.patch.e3dadb1231b5@nixpkgs.nixlore.dev>
References: <58378@nixpkgs.nixlore.dev> <58378.patch.e3dadb1231b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58378#discussion_r269256190
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -3,17 +3,18 @@
>  , traySupport  ? true,  libdbusmenu-gtk3
>  , pulseSupport ? false, libpulseaudio
>  , nlSupport    ? true,  libnl
> +, udevSupport  ? true,  libudev

```suggestion
, udevSupport  ? true,  udev
```

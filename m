From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Make build options configurable
Date: Wed, 02 Jan 2019 18:55:22 +0000
Message-ID: <53222.rc244820481@nixpkgs.nixlore.dev>
In-Reply-To: <53222.rc244820041@nixpkgs.nixlore.dev>
References: <53222@nixpkgs.nixlore.dev> <53222.rc244820041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53222#discussion_r244820481
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -46,79 +216,39 @@ in stdenv.mkDerivation rec {
> [...]
> +      "-Ddbuspolicydir=$out/etc/dbus-1/system.d"
> +      "-Ddbussessionservicedir=$out/share/dbus-1/services"
> +      "-Ddbussystemservicedir=$out/share/dbus-1/system-services"
> +      "-Dpamconfdir=$out/etc/pam.d"
> +      "-Dpkgconfigdatadir=$dev/share/pkgconfig"
> +      "-Dpkgconfiglibdir=$dev/lib/pkgconfig"
> +      "-Drootlibdir=$lib/lib"
> +      "-Drootprefix=$out"

Thanks for reviewing! I don't know what that means though. Can you give an example or point me at the right documentation?

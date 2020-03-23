From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] XP-PEN G430 Driver: init at 20190820
Date: Mon, 23 Mar 2020 20:14:47 +0000
Message-ID: <76180.rc396729528@nixpkgs.nixlore.dev>
In-Reply-To: <76180.patch.b6d1a7d209bd@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev> <76180.patch.b6d1a7d209bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180#discussion_r396729528
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchzip, autoPatchelfHook, libusb1, libX11, libXtst, qtbase, wrapQtAppsHook, libglvnd }:
> +stdenv.mkDerivation rec {
> +  name = "xp-pen-G430";

```suggestion
  pname = "xp-pen-G430";
```

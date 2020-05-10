From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP arduino core upgrade.
Date: Sun, 10 May 2020 10:41:51 +0000
Message-ID: <87479.rc422625526@nixpkgs.nixlore.dev>
In-Reply-To: <87479.patch.113aaba15550@nixpkgs.nixlore.dev>
References: <87479@nixpkgs.nixlore.dev> <87479.patch.113aaba15550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87479#discussion_r422625526
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-core/downloads.nix b/pkgs/development/arduino/arduino-core/downloads.nix
> @@ -100,10 +100,6 @@
>      url = "https://downloads.arduino.cc/liblistSerials/liblistSerials-1.4.2.zip";
>      sha256 = "1p58b421k92rbgwfgbihy0d04mby7kfssghpmjb4gk9yix09za3m";
>    };
> -  "build/shared/WiFi101-Updater-ArduinoIDE-Plugin-0.10.6.zip" = fetchurl {

Why did you remove this plugin instead of upgrading it to 0.10.10?

This is causing the build error you see.

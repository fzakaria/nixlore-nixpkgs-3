From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP arduino core upgrade.
Date: Sun, 10 May 2020 18:40:27 +0000
Message-ID: <87479.rc422682956@nixpkgs.nixlore.dev>
In-Reply-To: <87479.patch.113aaba15550@nixpkgs.nixlore.dev>
References: <87479@nixpkgs.nixlore.dev> <87479.patch.113aaba15550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87479#discussion_r422682956
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-core/downloads.nix b/pkgs/development/arduino/arduino-core/downloads.nix
> @@ -76,35 +76,36 @@
> [...]
> -  "build/shared/WiFi101-Updater-ArduinoIDE-Plugin-0.10.6.zip" = fetchurl {
> -    url = "https://github.com/arduino-libraries/WiFi101-FirmwareUpdater-Plugin/releases/download/v0.10.6/WiFi101-Updater-ArduinoIDE-Plugin-0.10.6.zip";
> -    sha256 = "1k23xyr5dmr60y8hb9x24wrgd4mfgvrzky621p6fvawn5xbdq8a3";
> +  "build/WiFi101-Updater-ArduinoIDE-Plugin-0.10.10.zip" = fetchurl {
> +    url = "https://github.com/arduino-libraries/WiFi101-FirmwareUpdater-Plugin/archive/v0.10.10.zip";
> +    sha256 = "1j6xy7ffrapk0brcfknaj72pvmzrf19sks8pm900ad7w897mksmv";
> +  };
> +   "build/libastylej-2.05.1-4.zip" = fetchurl {

This was moved from its original location for no good reason. Move it back where it was - just before "build/liblistSerials"

Also update to `libastylej-2.05.1-5` - you missed this update.

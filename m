From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Fri, 17 Nov 2017 18:57:51 +0000
Message-ID: <31075.rc151763203@nixpkgs.nixlore.dev>
In-Reply-To: <31075.rc151531611@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev> <31075.rc151531611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#discussion_r151763203
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runescape-launcher/wrapper.nix b/pkgs/games/runescape-launcher/wrapper.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildFHSUserEnv, runescape-launcher-runtime }:
> +
> +buildFHSUserEnv rec {
> +  name = "runescape-launcher-wrapper-${runescape-launcher-runtime.version}";
> +
> +  runScript = "${runescape-launcher-runtime}/bin/runescape-launcher";
> +

Any idea where might `/var/bamboo-home/bamboo-home-05/xml-data/build-dir/NXT-BUIL2082-BLR/devplatform/3rdPartyLibs/cpp/wxWidgets/lib/linux/Release/tls/x86_64` come from?

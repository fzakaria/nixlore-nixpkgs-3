From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Fri, 17 Nov 2017 19:13:48 +0000
Message-ID: <31075.rc151766924@nixpkgs.nixlore.dev>
In-Reply-To: <31075.rc151531611@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev> <31075.rc151531611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#discussion_r151766924
X-GitHub-Login: fusion809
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

Haven't the foggiest if you're asking me. I'm not a panda so I have no need for bamboo :P.

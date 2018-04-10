From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add TLAPS and TLA+ Toolbox
Date: Tue, 10 Apr 2018 08:26:46 +0000
Message-ID: <38589.rc180334372@nixpkgs.nixlore.dev>
In-Reply-To: <38589.patch.c4ef846c924c@nixpkgs.nixlore.dev>
References: <38589@nixpkgs.nixlore.dev> <38589.patch.c4ef846c924c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38589#discussion_r180334372
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/tlaplus/toolbox.nix b/pkgs/applications/science/logic/tlaplus/toolbox.nix
> @@ -0,0 +1,80 @@
> +{ lib, fetchzip, makeWrapper, makeDesktopItem, stdenv, jre, swt, gtk, libXtst, glib
> +, ... }:

also here.

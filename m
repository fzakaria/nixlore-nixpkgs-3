From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: 20171130 -> 20181113
Date: Mon, 26 Nov 2018 14:42:42 +0000
Message-ID: <51007.rc236280448@nixpkgs.nixlore.dev>
In-Reply-To: <51007.rc236058980@nixpkgs.nixlore.dev>
References: <51007@nixpkgs.nixlore.dev> <51007.rc236058980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51007#discussion_r236280448
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sunxi-tools/default.nix b/pkgs/development/tools/sunxi-tools/default.nix
> @@ -1,13 +1,13 @@
>  { stdenv, fetchFromGitHub, pkgconfig, libusb, zlib }:
>  
>  stdenv.mkDerivation {
> -  name = "sunxi-tools-20171130";
> +  name = "sunxi-tools-20181113";

Oh! misremembered that detail about why it would fail. I was sure the `version` attribute would have been in use there. Though I knew for sure it would fail. Thanks for the clarification and confirmation.

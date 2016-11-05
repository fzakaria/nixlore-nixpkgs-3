From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8-3_16_14 tweaks for the build on darwin
Date: Sat, 05 Nov 2016 21:32:17 +0000
Message-ID: <20110.rc86673660@nixpkgs.nixlore.dev>
In-Reply-To: <20110.rc86662339@nixpkgs.nixlore.dev>
References: <20110@nixpkgs.nixlore.dev> <20110.rc86662339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20110#discussion_r86673660
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/3.16.14.nix b/pkgs/development/libraries/v8/3.16.14.nix
> @@ -58,7 +59,7 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      install -vD out/Release/d8 "$out/bin/d8"
>      ${if stdenv.system == "x86_64-darwin" then ''

Good point, i've unified the usage within the file.

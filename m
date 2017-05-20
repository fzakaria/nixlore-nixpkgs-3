From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mikutter: new package
Date: Sat, 20 May 2017 10:28:40 +0000
Message-ID: <25852.rc117606816@nixpkgs.nixlore.dev>
In-Reply-To: <25852.patch.ff647bab8b89@nixpkgs.nixlore.dev>
References: <25852@nixpkgs.nixlore.dev> <25852.patch.ff647bab8b89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25852#discussion_r117606816
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pthread-stubs/default.nix b/pkgs/development/libraries/pthread-stubs/default.nix
> @@ -0,0 +1,17 @@
> +{stdenv, fetchurl}:
> +
> +stdenv.mkDerivation rec {
> +  name = "pthread-stubs-${version}";

we already have this package in `pkgs/servers/x11/xorg/default.nix`. It is reachable via `xlibs.libpthreadstubs`

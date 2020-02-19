From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.52 -> 5.53
Date: Wed, 19 Feb 2020 03:04:26 +0000
Message-ID: <80492.rc381054401@nixpkgs.nixlore.dev>
In-Reply-To: <80492.rc381048336@nixpkgs.nixlore.dev>
References: <80492@nixpkgs.nixlore.dev> <80492.rc381048336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80492#discussion_r381054401
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "Bluetooth support for Linux";
> -    homepage = http://www.bluez.org/;
> +    homepage = "http://www.bluez.org/";

oh nice, automatic quote enforcement

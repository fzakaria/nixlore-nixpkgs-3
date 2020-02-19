From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.52 -> 5.53
Date: Wed, 19 Feb 2020 02:37:56 +0000
Message-ID: <80492.rc381048336@nixpkgs.nixlore.dev>
In-Reply-To: <80492.patch.8f8b6459e9f3@nixpkgs.nixlore.dev>
References: <80492@nixpkgs.nixlore.dev> <80492.patch.8f8b6459e9f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80492#discussion_r381048336
X-GitHub-Login: bhipple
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

This should help slowly drag us forward toward https://github.com/NixOS/rfcs/pull/45 compliance, with some assistance from our robot overlords :grinning:

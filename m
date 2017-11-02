From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] NixOS/zabbix-{server,agent}: 1.8 -> 3.4 wip
Date: Thu, 02 Nov 2017 10:32:07 +0000
Message-ID: <31123.rc148493264@nixpkgs.nixlore.dev>
In-Reply-To: <31123.patch.59bb94a8cd80@nixpkgs.nixlore.dev>
References: <31123@nixpkgs.nixlore.dev> <31123.patch.59bb94a8cd80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31123#discussion_r148493264
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/1.8.nix b/pkgs/servers/monitoring/zabbix/1.8.nix
> @@ -0,0 +1,70 @@
> +{ stdenv, fetchurl, pkgconfig, postgresql, curl, openssl, zlib }:
> +
> +let
> +
> +  version = "1.8.22";

I don't think we need both zabbix versions. It also seems the old versions would not be maintained well.

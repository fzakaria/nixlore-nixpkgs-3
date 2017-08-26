From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fusion inventory: Init at 2.3.18
Date: Sat, 26 Aug 2017 10:31:54 +0000
Message-ID: <28503.rc135386572@nixpkgs.nixlore.dev>
In-Reply-To: <28503.patch.00bc46b72271@nixpkgs.nixlore.dev>
References: <28503@nixpkgs.nixlore.dev> <28503.patch.00bc46b72271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28503#discussion_r135386572
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/fusion-inventory/default.nix b/pkgs/servers/monitoring/fusion-inventory/default.nix
> @@ -0,0 +1,67 @@
> +{ stdenv, fetchurl, gnused, buildPerlPackage, perl, perlPackages

The `gnused` and `perl` parameters appear to be unused.

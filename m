From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ubertooth package and module
Date: Fri, 02 Apr 2021 15:14:27 +0000
Message-ID: <87750.rc606281607@nixpkgs.nixlore.dev>
In-Reply-To: <87750.patch.3f2942458880@nixpkgs.nixlore.dev>
References: <87750@nixpkgs.nixlore.dev> <87750.patch.3f2942458880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87750#discussion_r606281607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/ubertooth/default.nix b/pkgs/applications/radio/ubertooth/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, pkgconfig, libbtbb, libpcap , libusb1, bluez

pkgconfig -> pkg-config, fixed in https://github.com/NixOS/nixpkgs/pull/118330

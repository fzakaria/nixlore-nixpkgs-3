From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uvcdynctrl: init at 0.2
Date: Thu, 26 Oct 2017 02:56:28 +0000
Message-ID: <30806.rc147035883@nixpkgs.nixlore.dev>
In-Reply-To: <30806.patch.bca26dbc6757@nixpkgs.nixlore.dev>
References: <30806@nixpkgs.nixlore.dev> <30806.patch.bca26dbc6757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30806#discussion_r147035883
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uvcdynctrl/default.nix b/pkgs/os-specific/linux/uvcdynctrl/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, libxml2 }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.2";

Looks like version for this rev is `0.3.0`? https://github.com/cshorler/webcam-tools/blob/bee2ef3c9e350fd859f08cd0e6745871e5f55cb9/uvcdynctrl/CMakeLists.txt#L18

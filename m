From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winusb: init at 2017-01-30
Date: Sun, 07 May 2017 06:30:15 +0000
Message-ID: <25536.rc115135200@nixpkgs.nixlore.dev>
In-Reply-To: <25536.patch.3bf31db8c282@nixpkgs.nixlore.dev>
References: <25536@nixpkgs.nixlore.dev> <25536.patch.3bf31db8c282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25536#discussion_r115135200
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/winusb/default.nix b/pkgs/tools/misc/winusb/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchzip, makeWrapper
> +, parted, grub2_light, p7zip
> +, wxGTK30, gksu }:
> +
> +stdenv.mkDerivation rec {
> +  name = "winusb-2017-01-30";
> +
> +  src = fetchzip {

fetchFromGitHub

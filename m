From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: enable strictDeps
Date: Sat, 28 Mar 2020 07:52:57 +0000
Message-ID: <82786.rc399633500@nixpkgs.nixlore.dev>
In-Reply-To: <82786@nixpkgs.nixlore.dev>
References: <82786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82786#discussion_r399633500
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/qmk_firmware/default.nix b/pkgs/development/misc/qmk_firmware/default.nix
> @@ -31,7 +31,21 @@ in stdenv.mkDerivation {
>      avrgcc
>      avrbinutils
>      gcc-arm-embedded
> -    gcc-armhf-embedded

@matthewbauer

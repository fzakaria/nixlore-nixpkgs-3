From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: init xf86-video-vboxvideo at 1.0.0
Date: Tue, 13 Nov 2018 19:40:34 +0000
Message-ID: <50280.rc233194565@nixpkgs.nixlore.dev>
In-Reply-To: <50280.rc233194235@nixpkgs.nixlore.dev>
References: <50280@nixpkgs.nixlore.dev> <50280.rc233194235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50280#discussion_r233194565
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -13,7 +13,8 @@ let
>  
>    # Map video driver names to driver packages. FIXME: move into card-specific modules.
>    knownVideoDrivers = {
> -    virtualbox = { modules = [ kernelPackages.virtualboxGuestAdditions ]; driverName = "vboxvideo"; };

Actually, didn't realize this only effects xserver, so disregard the previous comment.

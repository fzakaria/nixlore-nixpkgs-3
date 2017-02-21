From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] usb-modeswitch: 2.2.1 -> 2.5.0 and nixos module
Date: Tue, 21 Feb 2017 05:33:25 +0000
Message-ID: <22264.rc102134752@nixpkgs.nixlore.dev>
In-Reply-To: <22264@nixpkgs.nixlore.dev>
References: <22264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22264#discussion_r102134752
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/usb_wwan.nix b/nixos/modules/hardware/usb_wwan.nix
> @@ -0,0 +1,26 @@
> [...]
> +with lib;
> +
> +{
> +  ###### interface
> +
> +  options = {
> +
> +    hardware.usb_wwan = {

The consensus is to use camelCase for nixos options instead of separators.

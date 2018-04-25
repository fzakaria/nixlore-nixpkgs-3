From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos lcdproc: module for lcdd/lcdproc
Date: Wed, 25 Apr 2018 06:18:44 +0000
Message-ID: <39137.rc183950594@nixpkgs.nixlore.dev>
In-Reply-To: <39137.rc183239402@nixpkgs.nixlore.dev>
References: <39137@nixpkgs.nixlore.dev> <39137.rc183239402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39137#discussion_r183950594
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lcd.nix b/nixos/modules/services/hardware/lcd.nix
> @@ -0,0 +1,147 @@
> [...]
> +          default = false;
> +          description = "Set group-write permissions on a USB device";
> +        };
> +
> +        usbVid = mkOption {
> +          type = str;
> +          default = "";
> +          description = "The vendor ID of the USB device to claim.";

in the wiki we have some hints to improve editor setups: https://nixos.wiki/wiki/Docbook_Editor_Configuration

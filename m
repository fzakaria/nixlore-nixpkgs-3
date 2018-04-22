From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos lcdproc: module for lcdd/lcdproc
Date: Sun, 22 Apr 2018 14:47:02 +0000
Message-ID: <39137.rc183239402@nixpkgs.nixlore.dev>
In-Reply-To: <39137.patch.077811ebe37f@nixpkgs.nixlore.dev>
References: <39137@nixpkgs.nixlore.dev> <39137.patch.077811ebe37f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39137#discussion_r183239402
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

It would be helpful for end-users if a command was added that shows how to figure out these usb ids.

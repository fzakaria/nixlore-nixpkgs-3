From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] utsushi: init at 3.57.0
Date: Tue, 13 Aug 2019 09:04:06 +0000
Message-ID: <65223.rc313289967@nixpkgs.nixlore.dev>
In-Reply-To: <65223.patch.32751f368192@nixpkgs.nixlore.dev>
References: <65223@nixpkgs.nixlore.dev> <65223.patch.32751f368192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65223#discussion_r313289967
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/utsushi/default.nix b/pkgs/misc/drivers/utsushi/default.nix
> @@ -0,0 +1,154 @@
> [...]
> +libusb, libtiff, imagemagick, sane-backends, tesseract,
> +}:
> +
> +/*
> +Alternatively, this package could use the "community source" at 
> +https://gitlab.com/utsushi/utsushi/
> +Epson provides proprietary plugins for networking, ocr and some more
> +scanner models. Those are not (yet ?) packaged here.

Would be easier to upstream these patches to a community fork.

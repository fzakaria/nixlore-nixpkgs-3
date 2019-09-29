From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagescan: init at 3.59.2
Date: Sun, 29 Sep 2019 11:12:15 +0000
Message-ID: <69894.rc329349564@nixpkgs.nixlore.dev>
In-Reply-To: <69894.rc329325920@nixpkgs.nixlore.dev>
References: <69894@nixpkgs.nixlore.dev> <69894.rc329325920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69894#discussion_r329349564
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/imagescan/default.nix b/pkgs/misc/drivers/imagescan/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    "--with-gtkmm"
> +    "--with-jpeg"
> +    "--with-magick"
> +    "--with-sane"
> +    "--with-tiff"
> +  ];
> +
> +  buildInputs = [ pkgconfig udev libusb.dev boost imagemagick sane-backends gtkmm2 ];

Absolutely! Adjusted accordingly.

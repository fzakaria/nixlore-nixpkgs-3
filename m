From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] utsushi: init at 3.57.0
Date: Thu, 01 Aug 2019 09:01:55 +0000
Message-ID: <65223.rc309594461@nixpkgs.nixlore.dev>
In-Reply-To: <65223.patch.32751f368192@nixpkgs.nixlore.dev>
References: <65223@nixpkgs.nixlore.dev> <65223.patch.32751f368192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65223#discussion_r309594461
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/utsushi/default.nix b/pkgs/misc/drivers/utsushi/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +    boost
> +    libusb
> +    libtiff
> +    libjpeg
> +    udev
> +    imagemagick
> +    sane-backends
> +    gnome2.gtkmm

Aliases should not be used in nixpkgs

```suggestion
    gtkmm2
```

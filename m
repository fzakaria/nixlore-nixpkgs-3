From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: init at 0.8.2
Date: Wed, 14 Jun 2017 19:04:29 +0000
Message-ID: <26575.rc122037367@nixpkgs.nixlore.dev>
In-Reply-To: <26575.patch.7ef9a9ffc170@nixpkgs.nixlore.dev>
References: <26575@nixpkgs.nixlore.dev> <26575.patch.7ef9a9ffc170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26575#discussion_r122037367
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ddcutil/default.nix b/pkgs/tools/misc/ddcutil/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    i2c-tools udev libgudev
> +    glib libusb libdrm xorg.libXrandr
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage    = http://www.ddcutil.com/;
> +    description = "Query and change Linux monitor settings using DDC/CI and USB";
> +   license     = licenses.gpl2;

Alignment is a bit off.

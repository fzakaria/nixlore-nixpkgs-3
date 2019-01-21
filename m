From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: init at 0.30.8
Date: Mon, 21 Jan 2019 21:12:21 +0000
Message-ID: <54090.rc249580084@nixpkgs.nixlore.dev>
In-Reply-To: <54090.patch.8602c49ddca5@nixpkgs.nixlore.dev>
References: <54090@nixpkgs.nixlore.dev> <54090.patch.8602c49ddca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54090#discussion_r249580084
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moolticute/default.nix b/pkgs/applications/misc/moolticute/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [ libusb1 qtbase qtwebsockets ];
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Mooltipass crossplatform daemon/tools";
> +    longDescription = ''
> +      This project aims to be an easy companion to your Mooltipass device and extend the power of the device to more platform/tools. With it you can manage your Mooltipass with a cross-platform app, as well as provide a daemon service that handle all USB communication with the device.

add some newlines, too long line

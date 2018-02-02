From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digitalbitbox: init at 2.2.2
Date: Fri, 02 Feb 2018 19:19:24 +0000
Message-ID: <33787.rc165735172@nixpkgs.nixlore.dev>
In-Reply-To: <33787.rc165386644@nixpkgs.nixlore.dev>
References: <33787@nixpkgs.nixlore.dev> <33787.rc165386644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787#discussion_r165735172
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/digitalbitbox/default.nix b/pkgs/applications/misc/digitalbitbox/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  libtool,
> +  libqrencode,
> +  libudev,
> +  libusb,
> +  makeWrapper,
> +  pkgconfig,
> +  qt59,
> +  withDebug ? false

Stripped the option out with 0c5f3d6972aded47db856108274f950da4047b18

From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] zemeroth: init at 0.6.0
Date: Mon, 09 Dec 2019 07:40:26 +0000
Message-ID: <70420.rc355298001@nixpkgs.nixlore.dev>
In-Reply-To: <70420.rc355196713@nixpkgs.nixlore.dev>
References: <70420@nixpkgs.nixlore.dev> <70420.rc355196713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70420#discussion_r355298001
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/zemeroth/default.nix b/pkgs/games/zemeroth/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +, pkgconfig
> +, makeWrapper
> +, makeDesktopItem
> +, alsaLib
> +, libGL
> +, libpthreadstubs
> +, libSM
> +, libudev

Changed to udev.

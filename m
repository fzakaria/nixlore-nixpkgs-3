From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] zemeroth: init at 0.6.0
Date: Sun, 08 Dec 2019 16:06:47 +0000
Message-ID: <70420.rc355196713@nixpkgs.nixlore.dev>
In-Reply-To: <70420.patch.2789402a2a1e@nixpkgs.nixlore.dev>
References: <70420@nixpkgs.nixlore.dev> <70420.patch.2789402a2a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70420#discussion_r355196713
X-GitHub-Login: lassulus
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

maybe we can change this to just udev, libudev is an alias to udev since 2018-04-25

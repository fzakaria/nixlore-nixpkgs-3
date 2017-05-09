From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desktopManager service: Add wallpaper options
Date: Tue, 09 May 2017 03:46:34 +0000
Message-ID: <25496.rc115402101@nixpkgs.nixlore.dev>
In-Reply-To: <25496.patch.738447963046@nixpkgs.nixlore.dev>
References: <25496@nixpkgs.nixlore.dev> <25496.patch.738447963046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25496#discussion_r115402101
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
> @@ -45,7 +73,7 @@ in
>              start = d.start
>              + optionalString (needBGCond d) ''
>                if [ -e $HOME/.background-image ]; then

shouldn't this check also be removed/edited?

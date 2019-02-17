From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-desktop-portal{,-gtk}: 1.1.0 -> 1.2.0
Date: Sun, 17 Feb 2019 20:09:47 +0000
Message-ID: <54299.c464502725@nixpkgs.nixlore.dev>
In-Reply-To: <54299@nixpkgs.nixlore.dev>
References: <54299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54299#issuecomment-464502725
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `gdk_pixbuf` should not be needed now by `xdg-desktop-portal`, since the validator is part of flatpak. Instead, we need to hard code the path to `@flatpak@/libexec` https://github.com/flatpak/xdg-desktop-portal/blob/f8e4054997a077bb7ab6bebe3dfc65145ec6941f/src/notification.c#L404
> 
> Was this addressed yet?

Don't think so, I'll add a patch for `xdg-desktop-portal`.

@GrahamcOfBorg build nixosTests.flatpak

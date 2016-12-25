From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xournal: Darwin support
Date: Sun, 25 Dec 2016 17:08:25 +0000
Message-ID: <21400.rc93831814@nixpkgs.nixlore.dev>
In-Reply-To: <21400.patch.346c1db2ac33@nixpkgs.nixlore.dev>
References: <21400@nixpkgs.nixlore.dev> <21400.patch.346c1db2ac33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21400#discussion_r93831814
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/xournal/default.nix b/pkgs/applications/graphics/xournal/default.nix
> @@ -2,7 +2,9 @@
>  , ghostscript, atk, gtk2, glib, fontconfig, freetype
>  , libgnomecanvas, libgnomeprint, libgnomeprintui
>  , pango, libX11, xproto, zlib, poppler
> -, autoconf, automake, libtool, pkgconfig}:

Why was this changed? Seems like it's the same package list, but the end-bracket's on a different line.
